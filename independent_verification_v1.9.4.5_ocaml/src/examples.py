"""Extra independent checks for §23.9 and §24.9. The numeric values
below are used only after the verifier has returned its own result."""
import json, sys
from pathlib import Path
import aids, audit, engine

def sample(folder):
    _,sources=engine.read_dictionary(Path(folder)/(engine.STEM+'_library.js'))
    observed={}
    cases=[
        ('0', 0,0,0,0),
        ('1', 1,1,1,0),
        ('eps', 1,1,0,0),
        ('1/eps', 1,1,None,0),
        ('(1-eps)/(1-eps)', 1,None,1,1),
        ('eps-1/3', 1,1,1,3),
        ('1,0\n0,1', 2,2,2,0),
        ('1,1\neta,eps', 2,1,1,1),
        ('(eps-eta)/(eps-eta)', 1,None,1,1)
    ]
    for text,over_field,zero,standard,first in cases:
        print('matrix',repr(text),file=sys.stderr,flush=True)
        row=aids.matrix(text,sources)
        audit.insist(row['verified'] and not row['skipped'],text+'.complete')
        check=(row['rank'],row['rankAtZero'],row.get('standardRank'),row['first'])
        audit.insist(check==(over_field,zero,standard,first),text)
        audit.insist(row['finite']==(standard is not None),text+'.finite')
        audit.insist(row['first']<=min(row['start'],row['witness']),text+'.bounds')
        observed[text]=row
    bad=aids.matrix('0,eps\n1/(eps-eps),0',sources)
    audit.insist(bad['undefinedEntry']==[2,1] and bad['verified'],'undefined element')
    # Force the fallback even on a host where the direct calculation
    # succeeds. A comparison with a different matrix must fail *first*.
    def prefix(text):
        program=observed[text]['program'].split('theorem input.rankAtZero')[0]
        return [line.strip() for line in program.split(';') if line.strip()]
    rejected=[]
    for text,n in [('1,0\n0,1',2),('(1-eps)/(1-eps)',1)]:
        try:
            aids.certifiedFirst(prefix(text),n,n,sources)
        except ValueError as exc:
            audit.insist('input.identity' in str(exc),text+'.early-failure')
            rejected.append({'text':text,'rejectedAtIdentity':True,'reason':str(exc)})
        else: raise ValueError('wrong matrix admitted')
    special=[]
    for text,n in [('1,1\neta,eps',2),('(eps-eta)/(eps-eta)',1)]:
        if 'firstTheorem' in observed[text]:
            row=observed[text]
            k,program,name=row['first'],row['program'],row['firstTheorem']
        else:
            k,program,name=aids.certifiedFirst(prefix(text),n,n,sources)
        audit.insist(k==observed[text]['first'],text+'.two-paths')
        special.append(dict(text=text,first=k,theorem=name,program=program))
    return dict(matrices=observed,undefined=bad,viaTheorem=special,
                differentMatrices=rejected)

if __name__=='__main__':
    print(json.dumps(sample(sys.argv[1] if len(sys.argv)>1 else engine.DEFAULT),
                     ensure_ascii=False,indent=2))

