"""§23.10. Check two proofs of an identical statement. The second
input is created only in memory after the unmodified run has finished."""
import json,sys
from pathlib import Path
import audit,engine,stage1

def compare(folder,results):
    _,sources=engine.read_dictionary(Path(folder)/(engine.STEM+'_library.js'))
    mod='B.Ch13.Assm'
    name='E.ev.cons'
    direct='= EAdd (EJ (Q (I Pos N0) (I Pos N1))) (EMul EE EZero) by E.j.zero, ring'
    split=['= EAdd EZero (EMul EE EZero) by ring',
           '= EAdd (EJ (Q (I Pos N0) (I Pos N1))) (EMul EE EZero) by <- E.j.zero']
    items=stage1.items(sources[mod])
    pos=next(i for i,s in enumerate(items) if s.startswith('theorem '+name+' '))
    index=next(i for i in range(pos+1,len(items)) if ' '.join(items[i].split())==direct)
    audit.insist(all(not x.startswith('theorem ') for x in items[pos+1:index]),'theorem scope')
    items[index:index+1]=split
    sources[mod]=';\n'.join(items)+';'
    row,=engine.native(sources,[mod],verbose=True)
    audit.insist(row['ok'],row.get('reason','proof failed'))
    baseline=next(r for r in map(json.loads,(Path(results)/'checked.jsonl').read_text(encoding='utf-8').splitlines())
                  if r['module']==mod)
    def get(r): return next(t for t in r['theorems'] if t['name']==name)
    a,b=get(baseline),get(row)
    audit.insist(audit.normalized(a)==audit.normalized(b),name+'.declaration')
    u,v=set(a['uses']),set(b['uses'])
    report=dict(module=mod,theorem=name,originalStep=direct,alternateSteps=split,
                sameStatement=True,original=a,alternate=b,
                originalCount=len(u),alternateCount=len(v),
                onlyInOriginal=sorted(u-v),onlyInAlternate=sorted(v-u))
    return report

if __name__=='__main__':
    result=compare(sys.argv[1] if len(sys.argv)>1 else engine.DEFAULT,
                   sys.argv[2] if len(sys.argv)>2 else 'new-run')
    print(json.dumps(result,ensure_ascii=False,indent=2))
    audit.insist(result['originalCount']==15 and result['alternateCount']==14
                 and result['onlyInOriginal']==['E.j.in'],'dependency difference')

