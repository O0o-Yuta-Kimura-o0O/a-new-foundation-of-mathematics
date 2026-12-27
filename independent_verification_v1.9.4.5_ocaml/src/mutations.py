"""Falsification tests. Only private copies of formal input text are changed."""
import json,sys
from pathlib import Path
import engine


def test(folder):
    _,src=engine.read_dictionary(Path(folder)/(engine.STEM+'_library.js'))
    variants=[
        ('delete induction case','B.Ch02','  case Nat.S bp;','', 'B.Ch02'),
        ('remove induction hypothesis','B.Ch02','= S k by ih;','= S k by compute;', 'B.Ch02'),
        ('alter claim','B.Ch02','NAdd N0 a = a;','NAdd N0 a = S a;', 'B.Ch02'),
        ('add a late rule','B.Ch02','theorem N.mul.in','rule Nat.late (k) : Nat k; theorem N.mul.in','B.Ch02'),
        ('unknown declaration','B.Ch02','theorem N.add.in','unknown Proof; theorem N.add.in','B.Ch02'),
        ('break transitive import','B.Ch02','  case Nat.S bp;','', 'B.Ch04'),
        ('change imported definition','S1.Ch02','N0 = λk0.λk1.k0','N0 = λk0.λk1.k1','B.Ch02'),
        ('unlicensed use of a premise','B.Ch02.Assm',' (h : N1 = N0)','', 'B.Ch02.Assm')
    ]
    results=[]
    for name,mod,orig,new,entry in variants:
        if orig not in src[mod]: raise ValueError('mutation pattern not found '+orig)
        inputs=dict(src)
        inputs[mod]=inputs[mod].replace(orig,new,1)
        row,=engine.native(inputs,[entry],timeout=30)
        if row['ok']: raise ValueError('accepted mutation '+name)
        results.append(dict(test=name,module=mod,change=[orig,new],checked=entry,
                            rejected=True,reason=row['reason']))
    row,=engine.native(src,['B.Ch04'],timeout=30)
    if not row['ok']: raise ValueError('original failed in fresh session')
    return results

if __name__=='__main__':
    print(json.dumps(test(sys.argv[1] if len(sys.argv)>1 else engine.DEFAULT),
                     ensure_ascii=False,indent=2))

