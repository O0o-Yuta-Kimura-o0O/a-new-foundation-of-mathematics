"""Metamorphic check. No original theorem identifiers needed for search,
except for p.same, which is explicitly part of the ring interface."""
import json, re, sys
from pathlib import Path
import audit, engine

def rename_test(directory,results):
    order,sources=engine.read_dictionary(Path(directory)/(engine.STEM+'_library.js'))
    names=set()
    special=set()
    for source in sources.values():
        for item in audit.lines(source):
            if item.startswith('theorem '):
                names.add(re.match(r'theorem ([A-Za-z0-9.]+)',item)[1])
            if item.startswith(('ring ','cring ')):
                special.add(item.split()[1]+'.same')
    audit.insist(special<=names and all('.' in n for n in names),'proof names')
    names-=special
    new={n:'Alias.'+str(i+1) for i,n in enumerate(sorted(names))}
    modules={m:'Component.'+str(i+1) for i,m in enumerate(order)}
    audit.insist(not (set(new)&set(modules)),'module names')
    mapping={**new,**modules}
    inverse={v:k for k,v in mapping.items()}
    token=re.compile(r'[A-Za-z][A-Za-z0-9]*(?:\.[A-Za-z0-9]+)+')
    for s in sources.values():
        audit.insist(not (set(token.findall(s))&set(inverse)),'alias collision')
    trial={modules[m]:token.sub(lambda x:mapping.get(x[0],x[0]),s) for m,s in sources.items()}
    rows=engine.native(trial,[modules[m] for m in order],verbose=True)
    audit.insist(all(r['ok'] for r in rows),'renamed run')
    changed=0
    for m in rows:
        m['module']=inverse[m['module']]
        for t in m['theorems']:
            if t['name'] not in special:
                t['name']=inverse[t['name']]
                changed+=1
    counts=audit.audit(order,sources,rows)
    # The output being compared was never read by the proof process.
    baseline=list(map(json.loads,(Path(results)/'checked.jsonl').read_text(encoding='utf-8').splitlines()))
    audit.insist(rows==baseline,'restored output')
    return dict(renamedModules=len(modules),renamedTheoremDeclarations=changed,
                distinctReplacements=len(new),retainedRingInterfaces=sorted(special),
                verified=counts['totalTheorems'],identicalAfterRestoringNames=True)

if __name__=='__main__':
    print(json.dumps(rename_test(sys.argv[1] if len(sys.argv)>1 else engine.DEFAULT,
          sys.argv[2] if len(sys.argv)>2 else 'new-run'),ensure_ascii=False,indent=2))

