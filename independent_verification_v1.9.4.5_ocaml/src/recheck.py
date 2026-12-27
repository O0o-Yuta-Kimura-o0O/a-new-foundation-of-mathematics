#!/usr/bin/env python3
"""A separate cold start. No previous result enters the proof process."""
import json, sys
from pathlib import Path
import audit,engine

def verify(directory,results):
    results=Path(results)
    order,sources=engine.read_dictionary(Path(directory)/(engine.STEM+'_library.js'))
    alternative=list(reversed(order))
    rows=engine.native(sources,alternative,verbose=True)
    audit.insist(all(r['ok'] for r in rows),'second run')
    rows.reverse()
    counts=audit.audit(order,sources,rows)
    # Read the first result only after the independent run has completed.
    baseline=[json.loads(t) for t in (results/'checked.jsonl').read_text(encoding='utf-8').splitlines()]
    audit.insist(len(rows)==len(baseline),'number of modules')
    comparisons=[]
    for m,b in zip(rows,baseline):
        audit.insist(m['module']==b['module'],'module name')
        same=0
        changed=[]
        audit.insist(len(m['theorems'])==len(b['theorems']),m['module'])
        for p,q in zip(m['theorems'],b['theorems']):
            audit.insist(audit.normalized(p)==audit.normalized(q),m['module']+'/'+p['name'])
            if set(p['uses'])==set(q['uses']): same+=1
            else: changed.append({'name':p['name'],'first':q['uses'],'second':p['uses']})
        comparisons.append({'module':m['module'],'statementsCompared':len(m['theorems']),
            'sameDependencies':same,'differentDependencies':changed})
    return dict(coldStart=True,order='reverse requests, dependencies first',
        identicalAfterReordering=(rows==baseline),
        sameDeclarations=sum(r['statementsCompared'] for r in comparisons),
        sameDependencies=sum(r['sameDependencies'] for r in comparisons),
        counts=counts,modules=comparisons)

if __name__=='__main__':
    report=verify(sys.argv[1] if len(sys.argv)>1 else engine.DEFAULT,
                  sys.argv[2] if len(sys.argv)>2 else 'new-run')
    print(json.dumps(report,ensure_ascii=False,indent=2))
    if not report['identicalAfterReordering']: sys.exit(1)

