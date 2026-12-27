"""Stage 1: direct syntax trees and an independent stack-based replay."""
import re, sys, json

if sys.getrecursionlimit()<5000:
    sys.setrecursionlimit(5000)

VERSION='1.9.4.5'
CURRENT='leftmost-outermost-interleaved'
OLD='leftmost-outermost'
ACCEPTED='8.0.1 8.0.4 8.1.0 8.1.1 1.5.20.0 1.6.0.0 1.6.0.1 1.6.0.2 1.6.0.3 1.6.1.0 1.7.0.0 1.8.0.0 1.8.1.0 1.9.0.0 1.9.1.1 1.9.1.2 1.9.2.0 1.9.3.0 1.9.4.0 1.9.4.1 1.9.4.2 1.9.4.3 1.9.4.4 1.9.4.5'.split()
NAME=r'(?:[a-zA-Z_][a-zA-Z_0-9]*|[0-9]+)'
MODULE=r'[a-zA-Z][a-zA-Z0-9]*(?:\.[a-zA-Z0-9]+)*'
TOKEN=re.compile(r'\s+|'+NAME+r'|[().λ\\]')
COMMANDS=r'(?:rel|relparam|rule|theorem|assume|param|auto|ring|cring)\s'


def need(ok, msg):
    if not ok: raise ValueError(msg)


def size(s):
    need(isinstance(s,str) and len(s.encode('utf-16-le'))<=600000,'text limit exceeded')


def items(text):
    clean=re.sub(r'(?://|--)[^\n\r]*','',text)
    return [p.strip() for p in clean.split(';') if p.strip()]


def modules(s):
    ns=re.split(r'[\s,]+',s.strip())
    need(ns and all(re.fullmatch(MODULE,n) for n in ns),'invalid module list')
    return ns


def route(text):
    lines=items(text)
    if any(re.match(COMMANDS,s) for s in lines): return 2
    if lines and all(re.match(r'use\s',s) for s in lines):
        if any(re.fullmatch(r'B\.Ch[0-9]+(?:\.Assm[0-9]*)?',n)
            for s in lines for n in re.split(r'[\s,]+',s[3:].strip())): return 2
    return 1


def expand(text,sources):
    table={}
    def read(lines,stack):
        stream=iter(lines)
        for s in stream:
            if re.match(r'module(?:\s|$)',s):
                key=s[6:].strip()
                need(re.fullmatch(MODULE,key),'bad module')
                body=[]
                depth=0
                for line in stream:
                    if re.match(r'module\s',line): depth+=1
                    if line=='endmodule':
                        if depth==0: break
                        depth-=1
                    body.append(line)
                else: raise ValueError('missing endmodule')
                table[key]=body
            elif re.match(r'use(?:\s|$)',s):
                for name in modules(s[3:]):
                    need(name not in stack,'module cycle '+name)
                    if name in table: block=table[name]
                    else:
                        need(name in sources,'unknown module '+name)
                        block=items(sources[name])
                    yield from read(block,stack+(name,))
            elif s=='endmodule':
                raise ValueError('unmatched endmodule')
            else: yield s
    return read(items(text),())


# Variables are strings or integers. Lambdas use one-element tuples and
# applications two-element tuples. A free textual "0" is not the index 0.
def check_tree(t):
    todo=[(t,0)]
    count=0
    while todo:
        x,d=todo.pop()
        count+=1
        need(d<512 and count<=80000,'tree limit exceeded')
        if isinstance(x,tuple): todo.extend((y,d+1) for y in x)


def parse(s, *, proof_term=False):
    size(s)
    tokens=[]
    pos=0
    while pos<len(s):
        m=TOKEN.match(s,pos)
        if not m: raise ValueError('invalid token near '+s[pos:pos+24])
        t=m.group()
        pos=m.end()
        if t[0].isdigit() and pos<len(s) and re.match(r'[a-zA-Z_]',s[pos]):
            raise ValueError('invalid numeric name')
        if not t.isspace(): tokens.append(t)
    tokens.append('')
    i=0
    def take():
        nonlocal i
        t=tokens[i]
        need(t!='','missing token')
        i+=1
        return t
    def ident():
        x=take()
        need(re.fullmatch(NAME,x),'name expected')
        return x
    def atom(ctx,d):
        if tokens[i]=='(':
            take()
            x=expression(ctx,d+1)
            need(take()==')','missing right parenthesis')
            return x
        x=ident()
        return ctx.index(x) if x in ctx else x
    def expression(ctx,d):
        need(proof_term or d<1024,'syntax depth limit')
        if tokens[i] in ('λ','\\'):
            take()
            x=ident()
            need(take()=='.','expected a dot')
            return (expression((x,)+ctx,d+1),)
        x=atom(ctx,d)
        while tokens[i]=='(' or re.fullmatch(NAME,tokens[i]):
            x=(x,atom(ctx,d))
        return x
    t=expression((),0)
    need(tokens[i]=='','unread term suffix')
    if not proof_term: check_tree(t)
    return t


def free(t):
    todo=[t]
    result=set()
    while todo:
        x=todo.pop()
        if isinstance(x,str): result.add(x)
        if isinstance(x,tuple): todo.extend(x)
    return result


def render(t):
    check_tree(t)
    avoid=free(t)
    def show(x,ctx):
        if isinstance(x,str): return x
        if isinstance(x,int): return ctx[x]
        if len(x)==1:
            n='x'+str(len(ctx))
            while n in avoid or n in ctx: n+='_'
            return '(λ'+n+'.'+show(x[0],(n,)+ctx)+')'
        return '('+show(x[0],ctx)+' '+show(x[1],ctx)+')'
    s=show(t,())
    size(s)
    return s


def references(t,env,future=()):
    done=set()
    active=set()
    todo=[(v,False) for v in free(t)]
    while todo:
        name,end=todo.pop()
        if end:
            done.add(name)
            active.remove(name)
        elif name not in done:
            need(name not in active,'cyclic definition '+name)
            if name not in env:
                need(name not in future,'forward reference '+name)
                continue
            active.add(name)
            todo.append((name,True))
            todo.extend((v,False) for v in free(env[name]))


def readInput(text,sources=None):
    size(text)
    records=[]
    all_names=set()
    for item in expand(text,sources or {}):
        m=re.match('^('+NAME+r')\s*=(?!=)\s*(.*)$',item,re.S)
        if m:
            k,s=m.groups()
            all_names.add(k)
            records.append((k,s,parse(s)))
        else: records.append((None,item,None))
    expressions=[]
    strings={}
    env={}
    redefined=[]
    for k,s,t in records:
        if k is not None:
            if k in env and k not in redefined: redefined.append(k)
            strings[k]=s
            env[k]=t
            continue
        parts=[a.strip() for a in s.split('==')]
        need(len(parts)<=2,'multiple equality signs')
        need(len(env)<=5000,'definition limit')
        record=dict(kind='equality' if len(parts)==2 else 'expression',source=s,
                    definitions=[dict(name=n,source=v) for n,v in strings.items()],
                    redefined=redefined[:],error=None)
        if len(parts)==2: record.update(lhs=parts[0],rhs=parts[1])
        try:
            for x in parts: references(parse(x),env,all_names)
        except ValueError as e: record['error']=str(e)
        expressions.append(record)
    return dict(expressions=expressions,definitionCount=len(env))


def start(source,defs,maxSteps):
    need(isinstance(defs,list) and len(defs)<=5000,'invalid definitions')
    need(type(maxSteps)==int and 0<=maxSteps<=100000,'invalid step budget')
    env={}
    for row in defs:
        k=row['name']
        need(re.fullmatch(NAME,k) and k not in env,'invalid or duplicate definition')
        env[k]=parse(row['source'])
    t=parse(source)
    references(t,env)
    return t,env


def lift(t,by,cutoff=0):
    if isinstance(t,int): return t+by if t>=cutoff else t
    if isinstance(t,str): return t
    return tuple(lift(x,by,cutoff+(len(t)==1)) for x in t)


def beta(body,arg):
    # Shift, replace the old binder, then remove one level.
    arg=lift(arg,1)
    def replace(x,d):
        if isinstance(x,int): return lift(arg,d) if x==d else x
        if isinstance(x,str): return x
        return tuple(replace(y,d+(len(x)==1)) for y in x)
    return lift(replace(body,0),-1)


def reduce_one(t,env,path=()):
    if isinstance(t,str) and t in env: return 'delta',path,t,env[t]
    if not isinstance(t,tuple): return
    if len(t)==2 and isinstance(t[0],tuple) and len(t[0])==1:
        return 'beta',path,None,beta(t[0][0],t[1])
    for i,edge in enumerate(['body'] if len(t)==1 else ['fn','arg']):
        p=reduce_one(t[i],env,path+(edge,))
        if p:
            rule,where,name,y=p
            return rule,where,name,t[:i]+(y,)+t[i+1:]


def evaluate(source,definitions=None,maxSteps=5000,onStep=None,signal=None):
    defs=definitions if definitions is not None else []
    trace=None
    last=None
    try:
        t,env=start(source,defs,maxSteps)
        last=render(t)
        trace=dict(schema='lambda-trace/1',version=VERSION,strategy=CURRENT,source=source,
                   definitions=defs,maxSteps=maxSteps,initial=last,steps=[],final=last,
                   expandedStart=None)
        while True:
            if trace['expandedStart'] is None and not free(t).intersection(env):
                trace['expandedStart']=last
            if signal is not None and (signal() if callable(signal) else signal.aborted):
                status='stopped'
                break
            if find(t,env) is None:
                status='normal-form'
                break
            if len(trace['steps'])==maxSteps:
                status='step-limit'
                break
            rule,path,name,t=reduce_one(t,env)
            after=render(t)
            step=dict(index=len(trace['steps'])+1,rule=rule,path=list(path),before=last,after=after)
            if name is not None: step['definition']=name
            trace['steps'].append(step)
            last=trace['final']=after
            if onStep is not None: onStep(step)
        trace['status']=status
        return dict(status=status,term=last,trace=trace)
    except Exception as e:
        msg=str(e) or type(e).__name__
        if trace is not None: trace.update(status='error',error=msg)
        return dict(status='error',term=last,error=msg,trace=trace)


def find(t,env,legacy=False):
    stack=[(t,[])]
    fallback=None
    while stack:
        x,path=stack.pop()
        if isinstance(x,str) and x in env: return 'delta',path,x
        if not isinstance(x,tuple): continue
        if len(x)==1: stack.append((x[0],path+['body']))
        else:
            f,a=x
            if isinstance(f,tuple) and len(f)==1:
                if not legacy: return 'beta',path,None
                if fallback is None: fallback='beta',path,None
            stack.append((a,path+['arg']))
            stack.append((f,path+['fn']))
    return fallback


def replay_step(t,path,env,name):
    if path:
        j=1 if path[0]=='arg' else 0
        u=replay_step(t[j],path[1:],env,name)
        return t[:j]+(u,)+t[j+1:]
    if name is not None: return env[name]
    (body,),arg=t
    def remove(x,d):
        if isinstance(x,int):
            if x>d: return x-1
            if x<d: return x
            def increase(a,inside):
                if isinstance(a,str): return a
                if isinstance(a,int): return a+d if a>=inside else a
                return tuple(increase(v,inside+int(len(a)==1)) for v in a)
            return increase(arg,0)
        if isinstance(x,str): return x
        return tuple(remove(v,d+int(len(x)==1)) for v in x)
    return remove(body,0)


def verifyTrace(trace):
    try:
        need(trace['schema']=='lambda-trace/1','unknown format')
        old=trace['version']=='8.0.0'
        need((old or trace['version'] in ACCEPTED) and
             trace['strategy']==(OLD if old else CURRENT),'version or strategy')
        limit=trace['maxSteps']
        t,env=start(trace['source'],trace['definitions'],limit)
        steps=trace['steps']
        need(isinstance(steps,list) and len(steps)<=limit,'step count')
        need(t==parse(trace['initial']),'initial term')
        expanded=None
        counts={'beta':0,'delta':0}
        for i in range(len(steps)+1):
            if expanded is None and not free(t).intersection(env): expanded=t
            redex=find(t,env,old)
            if i==len(steps): break
            step=steps[i]
            need(redex is not None,'extra step')
            rule,path,name=redex
            need(type(step['index'])==int and step['index']==i+1,'step index')
            need((step['rule'],step['path'],step.get('definition'))==redex,'redex')
            need(parse(step['before'])==t,'before term')
            t=replay_step(t,path,env,name)
            need(parse(step['after'])==t,'after term')
            counts[rule]+=1
        need(parse(trace['final'])==t,'final term')
        marker=trace['expandedStart']
        need((parse(marker) if marker is not None else None)==expanded,'expandedStart')
        state=trace['status']
        is_normal=redex is None
        if state=='normal-form': need(is_normal,'redex remains')
        elif state=='step-limit': need(len(steps)==limit and not is_normal,'incorrect limit')
        elif state=='error': need(isinstance(trace['error'],str) and trace['error'].strip(),'missing error')
        else: need(state=='stopped','unknown status')
        return dict(valid=True,status=state,steps=len(steps),normalForm=is_normal,**counts)
    except Exception as e:
        return dict(valid=False,reason=str(e) or type(e).__name__)


def checkEquality(lhs,rhs,**options):
    a,b=(evaluate(s,**options) for s in [lhs,rhs])
    valid=all(verifyTrace(x['trace'])['valid'] for x in [a,b])
    normal=valid and a['status']==b['status']=='normal-form'
    same=(parse(a['term'])==parse(b['term'])) if normal else None
    return dict(ok=normal and same,left=a,right=b,bothNormal=normal,same=same)


def run(text,sources=None,maxSteps=5000):
    job=readInput(text,sources)
    out=[]
    for rec in job['expressions']:
        if rec['error']: raise ValueError(rec['error'])
        kwargs=dict(definitions=rec['definitions'],maxSteps=maxSteps)
        if rec['kind']=='expression':
            row=evaluate(rec['source'],**kwargs)
            row.update(replay=verifyTrace(row['trace']))
        else: row=checkEquality(rec['lhs'],rec['rhs'],**kwargs)
        out.append(row)
    return dict(definitionCount=job['definitionCount'],expressions=out)


def history(data):
    need(len(data)<=20*1024*1024,'history file too large')
    h=json.loads(data)
    if h['schema']=='lambda-trace/1': traces,failures=[h],[]
    else:
        need(h['schema']=='lambda-trace-bundle/1' and h['version'] in ACCEPTED+['8.0.0'],'bundle version')
        traces,failures=h['traces'],h['failures']
    need(all(isinstance(a,list) and len(a)<=1000 for a in [traces,failures]),'history limit')
    for trace in traces:
        result=verifyTrace(trace)
        need(result['valid'],result.get('reason','invalid trace'))
    for f in failures:
        need(f['status']=='error' and isinstance(f['source'],str) and isinstance(f['error'],str),
             'bad failure record')
    return dict(schema='lambda-trace-bundle/1',version=VERSION,traces=traces,failures=failures)

