"""§23.9. Candidates are untrusted until verified in the proof language."""
import re
import engine

class ShortcutLimit(ValueError):
    pass


def guard(test,reason='shortcut limit'):
    if not test: raise ShortcutLimit(reason)


def nat(n):
    guard(type(n)==int and 0<=n<=10000)
    if n<=1: return 'N'+str(n)
    return '(S '*(n-1)+'N1'+')'*(n-1)


def wrap(name,*terms):
    return '('+' '.join([name,*terms])+')'


def cons(xs,name,end):
    return ''.join('('+name+' '+x+' ' for x in xs)+end+')'*len(xs)


class Polys:
    def __init__(self): self.changes=0

    def update(self,out,key,v):
        if v==0: return
        self.changes+=1
        x=out.get(key,0)+v
        if x: out[key]=x
        else: out.pop(key,None)
        guard(len(out)<=80 and self.changes<=12000 and abs(x)<=1000000)

    def add(self,a,b,sgn):
        out=a.copy()
        for k,v in b.items(): self.update(out,k,v*sgn)
        return out

    def mul(self,a,b):
        out={}
        for (e,h),x in a.items():
            for (f,i),y in b.items():
                guard(e+f<=24 and h+i<=24)
                self.update(out,(e+f,h+i),x*y)
        return out

    def combine(self,op,l,r):
        if l is None or r is None: return None
        a,b=l
        c,d=r
        if op in '+-':
            return self.add(self.mul(a,d),self.mul(b,c),1 if op=='+' else -1),self.mul(b,d)
        if op=='/':
            if not c: return None
            c,d=d,c
        return self.mul(a,c),self.mul(b,d)


ONE={(0,0):1}
def encode_poly(poly):
    def coeff(c):
        guard(abs(c)<=10000)
        if c<0: return '(Q (I Neg '+nat(-c)+') (I Pos N1))'
        return '(QOfN '+nat(c)+')'
    rows=[]
    for i in range(1+max((q for p,q in poly),default=-1)):
        last=max((p for p,q in poly if q==i),default=-1)
        row=[coeff(poly.get((j,i),0)) for j in range(last+1)]
        rows.append(cons(row,'QC','QN'))
    return cons(rows,'BiC','BiNil')


def show_poly(poly):
    if not poly: return "0"
    out=[]
    for key in sorted(poly,key=lambda k:(-sum(k),-k[0])):
        c=poly[key]
        mon=''.join(x+('^'+str(d) if d!=1 else '') for x,d in zip('εη',key) if d)
        coeff='' if abs(c)==1 and mon else str(abs(c))
        out.append((' − ' if c<0 else ' + ') if out else ('−' if c<0 else ''))
        out.append(coeff+mon)
    return ''.join(out)


def display(pair):
    if pair is None: return None
    a,b=pair
    n,d=show_poly(a),show_poly(b)
    if b==ONE or not a: return n
    if len(a)>1: n='('+n+')'
    if len(b)>1 or (len(b)==1 and (0,0) not in b and
       (abs(next(iter(b.values())))!=1 or min(next(iter(b)))>0)):
        d='('+d+')'
    return n+'/'+d


class Formula:
    def __init__(self,text):
        guard(len(text)<=200)
        sup='⁰¹²³⁴⁵⁶⁷⁸⁹'
        text=re.sub('['+sup+']+',lambda m:'^'+m[0].translate(str.maketrans(sup,'0123456789')),text)
        text=text.lower().translate(str.maketrans('−×÷ϵ','-*/ε'))
        self.ts=[]
        for v in re.findall(r'epsilon|eps|eta|[0-9]+|\S',text):
            self.ts.append({'epsilon':'ε','eps':'ε','eta':'η'}.get(v,v))
        guard(len(self.ts)<=84)
        self.ts.append('')
        self.pos=0
        self.p=Polys()

    def peek(self): return self.ts[self.pos]

    def take(self):
        v=self.peek()
        if not v: raise ValueError('expected arithmetic term')
        self.pos+=1
        return v

    def atom(self):
        token=self.take()
        if token=='(':
            value,text=self.expr()
            if self.take()!=')': raise ValueError('unbalanced expression')
        elif token in ('ε','η'):
            value=({(1,0) if token=='ε' else (0,1):1},ONE)
            text=wrap('PhiSome','KEps' if token=='ε' else 'KEta')
        elif token.isdecimal() and token.isascii():
            n=int(token)
            value=({(0,0):n} if n else {},ONE)
            text=wrap('PhiSome',wrap('KOfQ',wrap('QOfN',nat(n))))
        else: raise ValueError('unexpected token '+token)
        if self.peek()=='^':
            self.take()
            e=self.take()
            if not e.isdecimal(): raise ValueError('integer exponent required')
            e=int(e)
            guard(0<=e<=12)
            if value is not None:
                orig=value
                value=(ONE,ONE)
                for _ in range(e): value=self.p.combine('*',value,orig)
            text=wrap('KBind',text,'(λx.PhiSome (KPow x '+nat(e)+'))')
        return value,text

    def unary(self):
        if self.peek() not in ('+','-'): return self.atom()
        sign=self.take()
        v,u=self.unary()
        if sign=='+': return v,u
        if v is not None: v=({k:-c for k,c in v[0].items()},v[1])
        return v,wrap('KBind',u,'(λx.PhiSome (KNeg x))')

    def expr(self,level=1):
        nxt=self.unary if level==2 else lambda:self.expr(2)
        v,u=nxt()
        while self.peek():
            op=self.peek()
            if level==2 and op in ('ε','η','('): op='*'
            elif op in ('*/' if level==2 else '+-'): self.take()
            else: break
            other,right=nxt()
            v=self.p.combine(op,v,other)
            op_name={'+':'KAdd','-':'KSub','*':'KMul','/':'KDiv'}[op]
            body=wrap(op_name,'x','y')
            if op!='/': body=wrap('PhiSome',body)
            u=wrap('KBind',u,'(λx.KBind '+right+' (λy.'+body+'))')
        return v,u

    def read(self):
        pair,u=self.expr()
        if self.peek(): raise ValueError('unread arithmetic suffix')
        return pair,u


def certify(lines,sources):
    program='\n'.join(line+';' for line in lines)
    result=engine.check(program,sources)
    names=[s.split()[1] for s in lines if s.startswith('theorem ')]
    defs=[s.split()[0] for s in lines if not s.startswith(('theorem ','use '))]
    guard(names==[t['name'] for t in result['theorems']] and defs==result['definitions']
          and not any(result[k] for k in ('params','assumes','relparams','skipped','rules','relations'))
          and all(not t['uses'] for t in result['theorems']),'unexpected declarations or dependencies')
    return program


def arithmetic(text,sources):
    pair,u=Formula(text).read()
    lines=['use S1.Ch19','MixedTerm = '+u]
    if pair is None:
        lines+=['theorem mixed.undefined : MixedTerm = PhiNone by compute']
    else:
        candidate=wrap('KPair',*map(encode_poly,pair))
        lines+=['MixedAnswer = '+candidate,
                'theorem mixed.formed : KOk MixedAnswer = N0 by compute',
                'theorem mixed.value : KBind MixedTerm (λz.PhiSome (NAdd (KOk z) (KEqv z MixedAnswer))) = PhiSome N0 by compute']
    program=certify(lines,sources)
    return dict(defined=pair is not None,value=display(pair),program=program,verified=True)


def observe(lines,queries,sources):
    """Results of this pass cannot be imported into an ordinary verifier."""
    import subprocess, json
    data=dict(sources)
    data['<matrix>']=';\n'.join(lines)+';'
    completed=subprocess.run([str(engine.HERE/'checker'),'--read-values'],
        input=engine.encode(data,queries),stdout=subprocess.PIPE,stderr=subprocess.PIPE,
        timeout=120)
    if completed.returncode:
        raise ValueError('candidate computation failed: '+completed.stderr.decode()[:300])
    results=[json.loads(r) for r in completed.stdout.splitlines()]
    guard(len(results)==len(queries),'incomplete observations')
    return results


def certifiedFirst(lines,m,n,sources):
    """Try §24.9's fallback. Both equalities need kernel proofs, even if
    the requested dimensions and the conjectured value look plausible."""
    import stage1
    names={(2,2):('MxCross','Mx.ex.cross.first'),(1,1):('MxPole','Mx.ex.pole.first')}
    if (m,n) not in names: raise ValueError('no specified comparison for this shape')
    sample,thm=names[m,n]
    equal=f'theorem input.identity : InputMatrix = {sample} by compute'
    certify(lines+[equal],sources)
    # Read a conjecture from the public theorem statement. The entire
    # proof module must still be checked from its text by the next run.
    pattern=(r'theorem\s+'+re.escape(thm)+r'\s*:\s*MxRankFirst\s+N'+str(m)+
             r'\s+N'+str(n)+r'\s+'+sample+r'\s*=\s*N([0-9]+)(?:\s+by\s+.*)?')
    answers=[int(z[1]) for item in stage1.items(sources.get('B.Ch35',''))
             if (z:=re.fullmatch(pattern,item,re.S))]
    if len(answers)!=1: raise ValueError('no unique numerical claim for '+thm)
    k=answers[0]
    args=nat(m)+' '+nat(n)
    claim=(f'theorem input.first : MxRankFirst {args} InputMatrix = {nat(k)};\n'
           f'= MxRankFirst {args} {sample} by input.identity;\n'
           f'= {nat(k)} by {thm};\nqed')
    program=certify(lines+[equal,'use B.Ch35',claim],sources)
    return k,program,thm


def matrix(text,sources):
    rows=[re.split('[,，、]',row) for row in text.strip().splitlines()]
    if not rows or not 1<=len(rows)<=3 or not 1<=len(rows[0])<=3 or any(
            len(row)!=len(rows[0]) or any(not x.strip() for x in row) for row in rows):
        raise ValueError('shape: expected a rectangular matrix, at most three by three')
    m,n=len(rows),len(rows[0])
    lines=['use S1.Ch35']
    entries=[]
    for i,row in enumerate(rows,1):
        names=[]
        for j,item in enumerate(row,1):
            value,u=Formula(item.strip()).read()
            if value is None:
                program=certify(['use S1.Ch35','MxUndefined = '+u,
                      'theorem input.undefined : MxUndefined = PhiNone by compute'],sources)
                return dict(undefinedEntry=[i,j],verified=True,program=program)
            suffix=str(i)+str(j)
            orig,x='InputU'+suffix,'InputX'+suffix
            lines += [orig+' = '+u,x+' = '+orig+' KZero (λx.x)',
                      f'theorem input.some{suffix} : {orig} = PhiSome {x} by compute',
                      f'theorem input.ok{suffix} : KOk {x} = N0 by compute']
            names.append(x)
        entries.append(cons(names,'MxCons','MxNil'))
    a='InputMatrix'
    dims=f'{nat(m)} {nat(n)} '
    args=dims+a
    lines += [a+' = '+cons(entries,'MxCons','MxNil'),
              'theorem input.shape : MxShape '+args+' = N0 by compute']
    pending=[
        ('rank','number','MxRank '+args),
        ('rankAtZero','optional','MxRankAt '+args+' N0'),
        ('finite','number','MxFinite '+a),
        ('rows','indices','MxChosenRows '+args),
        ('columns','indices','MxChosenCols '+args),
        ('start','number','MxRankStart '+args),
        ('witness','number','MxWitnessStart '+args),
        ('first','number','MxRankFirst '+args)]
    values=observe(lines,[t+' '+s for k,t,s in pending],sources)
    if values[2]==0:
        extra=[('standardPart','matrix','MxSt '+a),
               ('standardRank','number','MxQRank '+dims+'(MxStData '+a+')')]
        values.extend(observe(lines,[t+' '+s for k,t,s in extra],sources))
        pending.extend(extra)
    def integer(n): return '(I '+('Neg' if n<0 else 'Pos')+' '+nat(abs(n))+')'
    def rational(q): return wrap('Q',*map(integer,q))
    def data(v): return cons(v,'MxCons','MxNil')
    def encode(t,x):
        if t=='number': return nat(x)
        if t=='indices': return data([nat(i) for i in x])
        if x is None: return 'PhiNone'
        payload=nat(x) if t=='optional' else data([data(list(map(rational,r))) for r in x])
        return wrap('PhiSome',payload)
    result={'skipped':[]}
    extra=[]
    for (field,mode,expression),x in zip(pending,values):
        if isinstance(x,dict):
            guard(field!='rank','field rank undecided')
            result['skipped'].append(field)
            continue
        statement='theorem input.'+field+' : '+expression+' = '+encode(mode,x)+' by compute'
        if field=='rank': lines.append(statement)
        else: extra.append((field,statement))
        if mode=='indices': x=[j+1 for j in x]
        if field=='finite': x=(x==0)
        result[field]=x
    good=lines+[s for k,s in extra]
    try:
        result['program']=certify(good,sources)
    except ValueError:
        good=lines[:]
        for k,s in extra:
            try: certify(good+[s],sources)
            except ValueError:
                result['skipped'].append(k)
                del result[k]
            else: good.append(s)
        result['program']=certify(good,sources)
    if 'first' in result['skipped'] and (m,n) in ((2,2),(1,1)):
        try:
            k,program,name=certifiedFirst(good,m,n,sources)
        except ValueError as exc:
            result['firstReason']=str(exc)
        else:
            result['first']=k
            result['firstTheorem']=name
            result['program']=program
            result['skipped'].remove('first')
    if result['skipped']:
        result['unconfirmed']={k:'candidate or proof not obtained within available search'
                               for k in result['skipped']}
    result['verified']=True
    return result

