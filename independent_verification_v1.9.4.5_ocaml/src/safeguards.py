"""Adversarial and boundary examples, independent of the supplied cases."""
import copy,json,sys
import engine,stage1

def run():
    results=[]
    def record(name,passed,detail=None):
        row=dict(id=name,passed=bool(passed))
        if detail is not None: row.update(detail=detail)
        results.append(row)
        if not passed: print('FAILED',name,str(detail)[:160],file=sys.stderr)
    def proof(name,text,expected=None,sources=None):
        try:
            report=engine.check(text,sources,timeout=15)
        except ValueError as reason:
            record(name,expected is None,str(reason))
        else:
            actual={t['name']:t['uses'] for t in report['theorems']}
            record(name,expected is not None and expected==actual,actual)

    proof('false-closed','Z = λa.λb.a; S = λn.λa.λb.b n; theorem no : S Z = Z by compute;')
    proof('opaque','param A B; theorem no : A = B by compute;')
    proof('no-eta','param H; theorem no : (λx.H x) = H by compute;')
    proof('fake-fixed-point','param A B; Y = λf.A; F = Y B; theorem no : F = B F by compute;')
    proof('real-fixed-point','param G; Fix = λa.(λb.a (b b)) (λc.a (c c)); F = Fix G; theorem yes : F = G F by compute;',{'yes':[]})
    proof('alpha','theorem yes : (λu.λv.u v) = (λa.λb.a b) by compute;',{'yes':[]})
    proof('shadowing','theorem no : (λu.λu.u) = (λa.λb.a) by compute;')
    proof('self-reference','param A B; theorem no : A = B by no;')
    proof('early-definition','U = V; V = λx.x; theorem noop : U = U by compute;')
    proof('unread-input','param A; theorem yes : A = A by compute; ignored text;')
    proof('bad-show','param A B; theorem no : A = B; show A = A; by compute; qed;')
    proof('bad-chain','param A B; theorem no : A = B; = A; qed;')
    proof('forged-record','param A B; verified no : A = B; theorem no : A = B by compute;')
    proof('unused-local-checked','module Bad; param A B; theorem no : A = B by compute; endmodule;')
    proof('failed-import','use Base; theorem next : A = B by fake;',
          sources={'Base':'param A B; theorem fake : A = B by compute;'})
    proof('module-cycle','use L; theorem x (a) : a = a by compute;',sources={'L':'use R;','R':'use L;'})
    proof('late-imported-rule','module M; rel R 1; rule R.id (x) : R x; endmodule; use M; rule R.more (y) : R y;')
    start='Z = λz.λs.z; S = λn.λz.λs.s n; rel N 1; rule N.Z : N Z; rule N.S (k : N) : N (S k); '
    proof('repeated-branch',start+'theorem t (x : N) : x = x; induction x; case N.Z; case N.Z; qed;')
    proof('no-rule', 'rel X 1; theorem t (x : X) : x = x; cases x; qed;')
    proof('reordered-branches',start+'theorem t (x : N) : x = x; cases x; case N.S k; case N.Z; qed;',{'t':[]})
    proof('unknown-rule',start+'theorem t (x : N) : x = x; cases x; case N.A; case N.S k; qed;')
    proof('no-post-proof-rule',start+'theorem t (x : N) : x = x by cases x; rule N.New (a) : N a;')
    proof('unproved-premise','param A; relparam R 1; assume H (a : R) : R a; theorem no : R A by H;')
    proof('unlicensed-case-evidence',start+'param P; theorem no : Z = S Z; cases P : N; case N.Z; case N.S k; qed;')
    proof('rewrite-dependencies','param A B; relparam R 1; assume p : R A; assume h : A = B; theorem t : R B by h, p;',{'t':['h','p']})
    proof('proof-only-local','param A B; theorem t (h : A = B) : B = A by h; theorem no : B = A by compute;')
    proof('unused-dependency','param A B; assume h : A = B; theorem yes : A = A by h;',{'yes':[]})
    proof('dependency-chain','param A B C; assume p : A = B; assume q : B = C; theorem t : A = C by p,q; theorem u : C = A by t;',{'t':['p','q'],'u':['p','q']})
    proof('distinct-origins','module Left; relparam P 1; endmodule; module Right; relparam P 1; endmodule; use Left,Right;')
    proof('shared-origin','module A; relparam R 1; endmodule; module B; use A; endmodule; module C; use A; endmodule; use B,C; theorem t (x : R) : R x by compute;',{'t':[]})
    proof('wrong-binder','theorem t [x] : x = x by compute;')
    proof('wrong-prefix','rel N 1; rule P.id (x) : N x;')
    proof('no-inductive-rule-for-parameter','relparam N 1; rule N.any (x) : N x;')
    proof('repeated-variable','theorem xx (x x) : x = x by compute;')
    proof('rule-conclusion-is-equality','rel R 1; rule R.bad (x) : x = x;')
    proof('case-no-ih',start+'param A B; assume base : A = B; theorem no (x : N) : A = B; cases x; case N.Z by base; case N.S k by ih; qed;')
    proof('branch-dependencies',start+'param F A; assume b : F Z = A; assume s (k : N) : F (S k) = A; theorem t (x : N) : F x = A; cases x; case N.Z by b; case N.S k by s; qed;',{'t':['b','s']})
    proof('no-local-leak',start+'param A B; assume one : A = B; theorem no (x : N) : A = B; cases x; case N.Z; have h : A = B by one; by h; case N.S k by h; qed;')
    proof('case-equality-needs-evidence',start+'param U; assume at : N U; theorem yes : U = U; cases U : N; case N.Z; case N.S m; qed;',{'yes':['at']})
    proof('empty-branch-must-close',start+'param A B; theorem no (x : N) : A = B; cases x; case N.Z; case N.S k; qed;')
    proof('unknown-field','param A; assume old (x) : x = A; theorem no : A = A by old{y := A};')
    proof('bad-premise-count','param A; assume h (x) : x = A; theorem no : A = A by h[compute];')
    proof('bad-equality-transitivity','param A B C D; assume ab : A = B; assume cd : C = D; theorem no : A = D by ab,cd;')
    proof('duplicate-import-conflict','module M; param A; endmodule; param A; use M;')
    proof('invalid-arity','rel R 01;')
    proof('bound-reserved','A = λcase.case; theorem t : A = A by compute;')
    proof('unscoped', 'param A; theorem t : B = B by compute;')
    deep='(S '*560+'Z'+')'*560
    proof('deep-stage2',start+f'theorem deep : N {deep} by compute;',{'deep':[]})
    for program in ['I = λx.x; I y;', '(λy.λz.y z) x0;', '(λx.x x) (λx.x x);']:
        r=stage1.run(program,maxSteps=5)['expressions'][0]
        record('valid-replay '+program,r['replay']['valid'])
    trace=stage1.run('I = λx.x; I y;')['expressions'][0]['trace']
    for key,value in [('path',['arg']),('index',0),('rule','beta'),('definition','Fake'),
                      ('after','y'),('before','y')]:
        changed=copy.deepcopy(trace)
        changed['steps'][0][key]=value
        record('tampered-step-'+key,not stage1.verifyTrace(changed)['valid'])
    for key,value in [('maxSteps',1),('status','step-limit'),('version','9.9.9'),
                      ('schema','bad'),('strategy','leftmost-outermost'),
                      ('initial','y'),('expandedStart',None),('final','z')]:
        record('tampered-'+key,not stage1.verifyTrace(dict(trace,**{key:value}))['valid'])
    r=stage1.evaluate('(λx.x) y',maxSteps=0)
    record('zero-budget',r['status']=='step-limit' and stage1.verifyTrace(r['trace'])['valid'])
    r=stage1.evaluate('(λx.x) y',signal=lambda:True)
    record('cancelled',r['status']=='stopped' and stage1.verifyTrace(r['trace'])['valid'])
    return results


if __name__=='__main__':
    rows=run()
    print(json.dumps(rows,ensure_ascii=False,indent=2))
    print(sum(r['passed'] for r in rows),'/',len(rows),file=sys.stderr)
    sys.exit(0 if all(r['passed'] for r in rows) else 1)

