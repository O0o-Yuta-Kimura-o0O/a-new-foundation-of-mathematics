"""Second reading of input declarations; independent of the proof parser."""
from collections import Counter
from pathlib import Path
import hashlib,json,re
import stage1


def insist(ok,where):
    if not ok:
        raise ValueError('audit mismatch: '+where)


def lines(text):
    return [' '.join(x.split()) for x in stage1.items(text)]


def split_top(s,sep):
    depth=0
    start=0
    for i,c in enumerate(s):
        depth+=(c=='(')-(c==')')
        if depth==0 and s.startswith(sep,i):
            yield s[start:i].strip()
            start=i+len(sep)
    yield s[start:].strip()


def term(s):
    return stage1.parse(s,proof_term=True)


def atom(text):
    if '=' in text:
        a,b=text.split('=')
        return '=',term(a),term(b)
    r,*args=split_top(text,' ')
    return r,tuple(term(v) for v in args if v)


def declaration(s):
    body=s[len('theorem '):].split(' by ')[0].strip()
    header,rest=split_top(body,':')
    name=header.split('(')[0].strip()
    header=header[len(name):].strip()
    variables=[]
    pre=[]
    while header:
        insist(header.startswith('('),name)
        depth=0
        for i,c in enumerate(header):
            depth+=(c=='(')-(c==')')
            if depth==0: break
        piece,header=header[1:i],header[i+1:].strip()
        left,sep,right=piece.partition(':')
        ns=left.split()
        right=right.strip()
        if not sep:
            variables.extend(ns)
        elif re.fullmatch('[A-Za-z][A-Za-z0-9]*', right):
            variables.extend(ns)
            pre.extend(atom(right+' '+v) for v in ns)
        else:
            pre.append(atom(right))
    parts=list(split_top(rest,'=>'))
    if len(parts)==2:
        pre.extend(atom(a) for a in split_top(parts[0],','))
    return name,variables,pre,atom(parts[-1])


def normalized(t):
    return t['name'],t['variables'],[atom(s) for s in t['premises']],atom(t['conclusion'])


def audit(order,sources,rows):
    insist(order==[m['module'] for m in rows],'module order')
    names=set()
    counts=Counter()
    names_only=Counter()
    refs={}
    parameters={}
    for name,row in zip(order,rows):
        insist(row['ok'],name)
        stmts=lines(sources[name])
        loc=[x.split()[1] for x in stmts if x.startswith('assume ')]
        uses=set(loc)
        for x in stmts:
            if x.startswith('use '):
                for n in stage1.modules(x[4:]): uses.update(refs[n])
        refs[name]=uses
        insist(loc==row['assumes'],name+'.assumptions')
        params=[p for x in stmts if x.startswith('param ') for p in x.split()[1:]]
        relparams=[x.split()[1] for x in stmts if x.startswith('relparam ')]
        insist(row['params']==params and row['relparams']==relparams,name+'.params')
        insist(not row['skipped'],name+'.skipped')
        parameters[name]=set(params+relparams)
        for x in stmts:
            if x.startswith('use '):
                for n in stage1.modules(x[4:]): parameters[name].update(parameters[n])
        for key,word in [('relations','rel'),('rules','rule')]:
            expected=[re.match(r'[a-z]+ ([a-zA-Z0-9.]+)',x)[1]
                      for x in stmts if x.startswith(word+' ')]
            insist(expected==row[key],name+'.'+key)
            counts[key]+=len(expected)
        if name.startswith('S1.'):
            insist(not (uses or parameters[name] or row['rules'] or row['relations']
                       or row['theorems']),name+'.stage1-content')
            counts['stage1Modules']+=1
            defined=[x.split('=',1)[0].strip() for x in stmts if not x.startswith('use ')]
            insist(defined==row['definitions'],name+'.definitions')
            data=stage1.readInput('use '+name+';',sources)
            insist(data['definitionCount']>=len(defined) and not data['expressions'],name+'.stage1')
            counts['definitions']+=len(defined)
            continue
        defined=[x.split(' ',1)[0] for x in stmts if re.match(r'^[a-zA-Z][a-zA-Z0-9]* = ',x)]
        insist(defined==row['definitions'],name+'.definitions')
        counts['stage2Definitions']+=len(defined)
        conditional='.Assm' in name
        group='conditional' if conditional else 'core'
        counts['stage2'+group.title()+'Modules']+=1
        counts[group+'Parameters']+=len(params)+len(relparams)
        counts[group+'TermParameters']+=len(params)
        counts[group+'RelationParameters']+=len(relparams)
        counts[group+'WithDependencies']+=0
        counts[group+'Assumptions']+=len(loc)
        if not conditional:
            insist(not (uses or parameters[name]),name+'.core')
        decls=[declaration(s) for s in stmts if s.startswith('theorem ')]
        entries=row['theorems']
        insist(len(decls)==len(entries),name+'.declaration-count')
        for expected,t in zip(decls,entries):
            key=name,t['name']
            insist(key not in names,str(key)+'.unique')
            names.add(key)
            names_only[t['name']]+=1
            insist(expected==normalized(t),str(key)+'.statement')
            deps=t['uses']
            insist(len(deps)==len(set(deps)) and set(deps)<=uses,str(key)+'.assumption-scope')
            counts[group+'Theorems']+=1
            counts[group+'AssumptionUses']+=len(deps)
            if deps: counts[group+'WithDependencies']+=1
    counts['totalTheorems']=len(names)
    counts['distinctNames']=len(names_only)
    counts['namesRepeatedAcrossModules']=sum(1 for k in names_only if names_only[k]>1)
    return dict(counts)


def checksum(path):
    return hashlib.sha256(Path(path).read_bytes()).hexdigest()

