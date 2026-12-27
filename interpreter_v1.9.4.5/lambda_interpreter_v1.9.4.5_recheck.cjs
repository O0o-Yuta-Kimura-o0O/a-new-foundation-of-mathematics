#!/usr/bin/env node
/* Independent checker for the v1.9.4.5 book. MIT License. Copyright (c) 2026 Yuta Kimura.
 * Usage: node lambda_interpreter_v1.9.4.5_recheck.cjs --all [--output results.json]
 * No package dependencies. No downloaded code, stored theorem objects or result files.
 */
'use strict';
const fs=require('node:fs'),path=require('node:path'),vm=require('node:vm');
const assert=require('node:assert/strict'),strict=assert,crypto=require('node:crypto');
const base=path.join(__dirname,'lambda_interpreter_v1.9.4.5');
const read=ext=>fs.readFileSync(base+ext,'utf8');
const sha=s=>crypto.createHash('sha256').update(s).digest('hex');
const trusted={
  "lambda-core": "1329cfa122b5123ff631d79861a14c3b440e7cd0fb6237bcfa2af8b0cab732ac",
  "proof-verifier": "b6e4f7e7f0dd7adf3b1e2063afa5858f3f58dad64faa382ac2356b05f72907e6",
  "input-aids": "00b68d22e3a222ffb896313119e581cda41bfc2d519dd082289cd1045ee2868b"
};
function importEngine(){
 const html=read('.html');
 const blocks=Object.entries(trusted).map(([name,digest])=>{
   const key='<script id="'+name+'">';
   const i=html.indexOf(key);
   assert(i>=0 && i===html.lastIndexOf(key),'Missing or repeated '+name);
   const k=i+key.length,j=html.indexOf('</script>',k);
   assert(j>k);
   const code=html.slice(k,j).trim();
   assert.equal(sha(code),digest,'Engine mismatch in '+name+'. Use matched distribution files.');
   return {name,code};
 });
 for(const {name,code} of blocks)vm.runInThisContext(code,{filename:name+'.js'});
}
// The library is read as text. Even an edited library cannot run as JavaScript here.
function importText(){
 const raw=read('_library.js');
 const field=(name,shape)=>{
  const start=new RegExp('\\b'+name+'\\s*:\\s*Object\\.freeze\\(\\s*').exec(raw);
  assert(start,'Missing field '+name);
  let i=start.index+start[0].length,d=0,inString=false;
  assert.equal(raw[i],shape);
  for(let j=i;j<raw.length;++j){
   const c=raw[j];
   if(inString&&c==='\\'){j++;continue;}
   if(c==='"'){inString=!inString;continue;}
   if(inString)continue;
   if(c==='['||c==='{')d++;
   if((c===']'||c==='}')&&--d===0)return JSON.parse(raw.slice(i,j+1));
  }
  throw Error('Truncated '+name);
 };
 const lib={order:field('order','[').map(x=>x.name),sources:field('sources','{')};
 assert.equal(new Set(lib.order).size,lib.order.length);
 assert.deepEqual(lib.order.slice().sort(),Object.keys(lib.sources).sort());
 assert(Object.values(lib.sources).every(x=>typeof x==='string'));
 return {lib,librarySHA256:sha(raw)};
}
const {lib,librarySHA256}=importText();
globalThis.BOOK_LIBRARY_V810=lib;
importEngine();
assert.equal(LambdaCore.version,'1.9.4.5');



function audit(lib,results){
  const seen=new Set(),names=new Set(),assumptions=new Set(),used=new Set(),entries=[];
  const totals={stage1Modules:0,definitions:0,stage2CoreModules:0,coreTheorems:0,stage2ConditionalModules:0,
     conditionalTheorems:0,totalTheorems:0,coreAssumptionUses:0,coreParameters:0,coreAssumptions:0,explicitAssumptions:0,
     distinctDependencies:0,dependencyPairs:0,constantParameters:0,relationParameters:0,skippedLines:0,headerMatches:0};
  assert.equal(results.length,lib.order.length);
  for(const [i,record]of results.entries()){
    const n=record.name,text=lib.sources[n],one=n.startsWith('S1.'),conditional=/\.Assm\d*$/.test(n);
    assert(!seen.has(n));seen.add(n);
    const take=lib.order[i];
    assert.equal(n,typeof take==='string'?take:take.name);
    const parts=text.split(/\r?\n/).map(z=>z.replace(/(?:\/\/|--).*$/,'')).join(' ').split(';').map(p=>p.trim().replace(/\s+/g,' ')).filter(Boolean);
    const lines=parts.filter(p=>/^theorem /.test(p)).map(p=>p.slice(8).split(' by ')[0]);
    const decl=k=>parts.filter(p=>p.startsWith(k+' ')).flatMap(p=>p.split(' ').slice(1));
    assert.deepEqual(record.ownDecls.params,decl('param'));
    assert.deepEqual(record.ownDecls.relparams,parts.filter(x=>x.startsWith('relparam ')).map(z=>z.split(' ')[1]));
    assert.deepEqual(record.ownDecls.assumes,parts.filter(x=>x.startsWith('assume ')).map(z=>z.split(' ')[1]));
    assert.deepEqual(record.theorems,lines.map(z=>z.split(' ')[0]));
    assert.deepEqual(record.declarations.map(d=>d.statement),lines);
    totals.skippedLines+=record.skipped;
    assert.equal(record.skipped,0);
    const current=new Set();
    if(one) {
      totals.stage1Modules++;
      assert.equal(lines.length,0);
      assert.deepEqual(record.definitions,parts.filter(p=>!p.startsWith('use ')).map(p=>p.split(/\s*=/)[0]));
      totals.definitions+=record.definitions.length;
    }else if(conditional) {
      totals.stage2ConditionalModules++;totals.conditionalTheorems+=lines.length;
      totals.explicitAssumptions+=record.ownDecls.assumes.length;
      totals.constantParameters+=record.ownDecls.params.length;
      totals.relationParameters+=record.ownDecls.relparams.length;
      for(const name of record.ownDecls.assumes)assumptions.add(name);
    }else{
      totals.stage2CoreModules++;totals.coreTheorems+=lines.length;
    }
    if(!conditional){
      totals.coreParameters+=record.ownDecls.params.length+record.ownDecls.relparams.length;
      totals.coreAssumptions+=record.ownDecls.assumes.length;
      assert(Object.values(record.ownDecls).every(list=>!list.length));
    }
    for(const [j,d] of record.declarations.entries()){
      assert.equal(d.name,record.theorems[j]);assert(!current.has(d.name));current.add(d.name);names.add(d.name);
      totals.totalTheorems++;totals.headerMatches++;
      if(!conditional){totals.coreAssumptionUses+=d.assumptions.length;assert.equal(d.assumptions.length,0);}
      for(const a of d.assumptions){used.add(a);totals.dependencyPairs++;}
      assert.deepEqual(d.assumptions,[...new Set(d.assumptions)].sort());
    }
    entries.push({module:n,sha256:crypto.createHash('sha256').update(text).digest('hex'),
       count:record.theorems.length,definitions:record.definitions.length,ownDecls:record.ownDecls,
       theorems:record.declarations.map(d=>({name:d.name,statement:d.statement,clause:d.clause,uses:d.assumptions}))});
  }
  for(const a of used)assert(assumptions.has(a));
  totals.distinctDependencies=used.size;
  totals.distinctNames=names.size;
  return {totals,entries};
}

async function run(c){
 const input=c.input;
 if(c.mode==='route') return {stage:LambdaCore.route(input)};
 if(c.mode==='replay') return LambdaCore.verifyTrace(input);
 if(c.mode==='stage1'){
   const batch=LambdaCore.readInput(input),normalForms=[];
   for(const e of batch.expressions){
     if(e.error)return {rejected:e.code,reason:e.error};
     const opts={definitions:e.definitions,maxSteps:c.maxSteps};
     if(e.kind==='equality'){
       const r=await LambdaCore.checkEquality(e.lhs,e.rhs,opts);
       return {ok:r.ok,leftStatus:r.left.status,rightStatus:r.right.status,leftTrace:r.left.trace};
     }
     const r=await LambdaCore.evaluate(e.source,opts);
     if(r.status==='error')return {rejected:r.code,reason:r.error};
     strict.equal(r.status,'normal-form');strict.equal(LambdaCore.verifyTrace(r.trace).valid,true);
     normalForms.push(r.term);
   }
   return {normalForms};
 }
 if(c.mode==='stage2'){
   const V=createProofSuite(lib.sources).makeVerifier();
   try{V.check(input);}catch(e){if(e instanceof RangeError || e instanceof TypeError || e instanceof ReferenceError) throw e;return {accepted:false,reason:e.message};}
   return {accepted:true,theorems:Object.fromEntries(V.theorems.map(n=>[n,V.kernel.usesOf(V.kernel.facts.get(n))]))};
 }
 if(c.mode==='arithmetic'||c.mode==='matrix')return InputAids[c.mode](input,lib.sources);
 throw Error('Unrecognized test mode');
}

function extraTests(data){
const probes=[];
function test(name,f){
 f();console.error('PASS',name);probes.push(name);
}
const run=(program,modules={})=>createProofSuite(modules).makeVerifier().check(program);
const accept=(n,s,modules)=>test(n,()=>assert.equal(run(s,modules).skipped,0));
const reject=(n,s,modules)=>test(n,()=>assert.throws(()=>run(s,modules),e=>e.constructor.name==='Reject'));
const codes='Z = λz.λs.z; S = λa.λz.λs.s a; O = S Z; ';
const base=codes+'rel N 1; rule N.Z : N Z; rule N.S (a : N) : N (S a); ';
const rec=base+'Y = λf.(λx.f (x x)) (λx.f (x x)); Copy = Y (λr.λa.a Z (λk.S (r k))); ';
const induction='theorem id.2 (x : N) : Copy x = x; induction x; case N.Z; case N.S k by ih; qed;';
accept('empty base branch checked by conversion',rec+induction);
reject('empty branch with missing evidence',rec+induction.replace('k by ih','k'));
reject('missing branch',rec+induction.replace('case N.Z;',''));
reject('repeated branch',rec+induction.replace('N.S k by ih','N.Z'));
reject('unknown rule',rec+induction.replace('case N.S','case N.T'));
reject('late rule',rec+induction+' rule N.Late (x) : N x;');
reject('rule on imported relation','module M; '+base+'endmodule; use M; rule N.Fast (x) : N x;');
reject('extra proof text',rec+induction+'by ih;');
reject('mismatched end of chain',base+'theorem wrong : Z = O; = Z; qed;');
reject('mismatched show',base+'theorem wrong : Z = O; show Z = Z; by compute; qed;');
reject('unknown theorem',base+'theorem wrong : Z = O by magic;');
reject('self reference',base+'theorem wrong : Z = O by wrong;');
reject('use before definition',base+'theorem wrong : Z = O by fix; assume fix : Z = O;');
reject('missing named premise','param A B; theorem back : B = A by bridge;');
reject('false equation by computation',base+'theorem wrong : O = Z by compute;');
reject('eta rule unavailable','param F; theorem wrong : (λx.F x) = F by compute;');
reject('fake fixed point','Y = λg.λx.x; A = Y (λa.λx.λy.y); theorem wrong : A = (λx.λy.y) by compute;');
reject('parameter is not a constructor',base+'param A; theorem wrong : N A by compute;');
reject('abstract relation elimination','relparam R 1; param A B; theorem wrong (x : R) : A = B; cases x; qed;');
reject('empty relation elimination','rel R 1; param A B; theorem wrong (x : R) : A = B; cases x; qed;');
reject('contradiction requires a separator','param X Y; theorem wrong (x) (h : x = x) : X = Y; absurd h; qed;');
reject('unusable rule name',codes+'rel N 1; rule M.Z : N Z;');
reject('duplicated definition',codes+'Z = O;');
reject('parse invalid suffix',base+'theorem ok : Z = Z by compute; garbage;');
reject('circular import','use A;', {A:'use B;',B:'use A;'});
reject('unguarded reference to private module','module New; '+base+'endmodule; theorem wrong : N Z by compute;');
accept('shared dependency once','use Left, Right; theorem ok : N O by N.S;',{Left:'use Core;',Right:'use Core;',Core:base});
test('only used assumptions propagate',()=>{
 const x=run('param A B C; assume one : A = B; assume two : B = C; assume spare : C = A; theorem chain : A = C; = B by one; = C by two; qed; theorem inverse : C = A by chain;');
 assert.deepEqual(x.declarations.map(t=>t.assumptions),[['one','two'],['one','two']]);
});
test('failed block exports nothing',()=>{
 const s=createProofSuite({Bad:base+' theorem first : N Z by N.Z; theorem bad : Z = O by compute;'});
 for(let k=0;k<2;k++)assert.throws(()=>s.ensureModule('Bad'));
 assert.throws(()=>s.makeVerifier().check('theorem wrong : N Z by first;'));
});
test('mutating the public view cannot change an import',()=>{
 const s=createProofSuite({M:base+'theorem proof : N Z by N.Z;'});
 const r=s.ensureModule('M').meta;r.declarations[0].statement='proof : Z = O';r.theorems.push('invented');
 assert.throws(()=>s.makeVerifier().check('use M; theorem wrong : Z = O by proof;'));
 assert.equal(s.ensureModule('M').meta.theorems.length,1);
});
test('forged proof handle rejected',()=>{
 const v=createProofSuite().makeVerifier();v.check(base+'theorem good : N Z by N.Z;');
 const p=v.kernel.facts.get('good');
 assert.throws(()=>v.kernel.usesOf({...p}));assert.deepEqual(v.kernel.usesOf(p),[]);
});
test('closed constructor chain longer than search depth',()=>{
 const term='(S '.repeat(34)+'Z'+')'.repeat(34);
 run(base+'theorem big : N '+term+' by compute;');
});
test('ring comparison rejects false equality',()=>{
 assert.throws(()=>run('use B.Ch07; theorem wrong (x : Nat) : NAdd x N1 = x by ring;',data.sources),e=>e.constructor.name==='Reject'&&/wrong/.test(e.message));
});
test('actual library proof with a removed base rule',()=>{
 const s=data.sources['B.Ch02'];
 const changed=s.replace(/case Nat\.Z;/,'case Nat.S;');
 assert.notEqual(changed,s);assert.throws(()=>createProofSuite({...data.sources,'B.Ch02':changed}).ensureModule('B.Ch02'),e=>e.constructor.name==='Reject'&&/N\.add\.in/.test(e.message));
});
return probes;
}

function compareOrder(lib,engine){
 const name='B.Ch13.Assm',title='E.ev.cons',src=lib.sources[name];
 const left='EJ (Q (I Pos N0) (I Pos N1))',right='EAdd ('+left+') (EMul EE EZero)';
 const line='= '+right+' by E.j.zero, ring;';
 const original=src.slice(src.indexOf('theorem '+title+' ')).split('qed;')[0]+'qed;';
 assert.equal(original.split(line).length,2);
 const test1=original.replace(title,'Route.a').replace(line,
    '= '+left+' by <- E.j.zero;\n  = '+right+' by ring;');
 const test2=original.replace(title,'Route.b').replace(line,
    '= EAdd EZero (EMul EE EZero) by ring;\n  = '+right+' by <- E.j.zero;');
 const code='use '+name+';\n'+test1+'\n'+test2;
 const v=engine.makeVerifier(),r=v.check(code);
 assert.equal(r.skipped,0);assert.equal(r.theorems.length,2);
 assert(Object.values(r.ownDecls).every(a=>a.length===0));
 const [a,b]=r.declarations;
 assert.equal(a.clause,b.clause);
 assert.deepEqual(a.assumptions.filter(x=>x!=='E.j.in'),b.assumptions);
 assert(a.assumptions.includes('E.j.in'));
 return {module:name,theorem:title,code,proofs:r.declarations};
}

async function examplesAndAttacks(){
 const tests=JSON.parse(read('_tests.json')).cases;
 const details=[];
 for(const c of tests) {
   let result;
   try {result=await run(c);}
   catch(e){if(typeof e.code==='string'&&e.code!=='ERR_ASSERTION')result={rejected:e.code,reason:e.message};else throw e;}
   const observed={};
   for(const [k,v] of Object.entries(c.expect)){
     assert.deepEqual(result[k],v,c.id+' '+k);
     observed[k]=result[k];
   }
   details.push({id:c.id,mode:c.mode,observed});
   console.error('PASS',c.mode,c.id);
 }
 const probes=extraTests(lib);
 const calculation=compareOrder(lib,createProofSuite(lib.sources));
 return {testCount:tests.length,extraCount:probes.length,examples:details,probes,calculation};
}
function checkAll(wholeFirst=true,only){
 const start=Date.now(),names=only?[only]:lib.order;
 let n=0;
 const engine=createProofSuite(lib.sources,{wholeFirst});
 const all=[];
 for(const name of names){
   const result=engine.ensureModule(name).meta;
   assert.equal(result.name,name);assert.equal(result.skipped,0);
   n+=result.theorems.length;all.push(result);
   console.error('['+all.length+'/'+names.length+']',result.name,result.theorems.length,'total',n);
 }
 if(only)return {only,modules:all};
 const checked=audit(lib,all);
 const qualified=new Set();
 for(const q of all){
   const own=new Set(q.ownDecls.assumes);
   for(const t of q.declarations)for(const a of t.assumptions){
      assert(own.has(a),'Non-local assumption in this corpus: '+q.name+' '+a);
      qualified.add(q.name+' '+a);
   }
 }
 checked.totals.distinctModuleAssumptions=qualified.size;
 for(const [k,n] of Object.entries({stage1Modules:29,definitions:1006,stage2CoreModules:30,coreTheorems:4526,stage2ConditionalModules:25,conditionalTheorems:410,totalTheorems:4936,coreAssumptionUses:0,coreParameters:0,coreAssumptions:0,explicitAssumptions:356,constantParameters:146,relationParameters:27,skippedLines:0,headerMatches:4936})) assert.equal(checked.totals[k],n,k);
 return {strategy:wholeFirst?'whole before parts':'parts first',...checked,kernel:engine.statistics(),elapsedMilliseconds:Date.now()-start};
}
async function main(args){
 const usage='node '+path.basename(__filename)+' [--all | --tests | --alternate | --module NAME | --input FILE] [--output NEW.json]';
 if(args.includes('--help')){console.log(usage);return;}
 let output;
 const out=args.indexOf('--output');
 if(out>=0){output=args[out+1];assert(output,usage);args.splice(out,2);}
 const action=args.shift()||'--all';
 let results;
 if(action==='--input'){
   const file=args.shift();assert(file&&!args.length,usage);
   const text=fs.readFileSync(file,'utf8'),v=createProofSuite(lib.sources).makeVerifier();
   results=v.check(text);
   assert.equal(results.skipped,0);
 }else if(action==='--module'){
   const name=args.shift();assert(lib.order.includes(name)&&!args.length,usage);
   results=checkAll(true,name);
 }else{
   assert(['--tests','--all','--alternate'].includes(action)&&!args.length,usage);
   results=action==='--tests'?await examplesAndAttacks():checkAll(action!=='--alternate');
 }
 const report={release:LambdaCore.version,action,node:process.version,librarySHA256,codeSHA256:trusted,...results};
 if(output)fs.writeFileSync(output,JSON.stringify(report,null,2)+'\n',{flag:'wx'});
 const summary=report.totals|| (action==='--tests'?{tests:report.testCount,additional:report.extraCount,alternativeProofs:report.calculation.proofs.map(x=>[x.name,x.assumptions.length])}:results);
 console.log(JSON.stringify(summary,null,2));
}
if(require.main===module)main(process.argv.slice(2)).catch(e=>{
 console.error('FAILED',e.where||'',e.stack||String(e));process.exitCode=1;
});
module.exports={LambdaCore,createProofSuite,InputAids,lib,checkAll,examplesAndAttacks,compareOrder};

