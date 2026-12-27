#!/usr/bin/env python3
"""Console front end for the second, spec-based interpreter."""
import argparse, csv, json, pathlib, subprocess, sys, time
import accept, aids, audit, engine, stage1

Path=pathlib.Path


def dump(item):
    return json.dumps(item,ensure_ascii=False,indent=2,sort_keys=True)


def write(folder,name,data):
    (folder/name).write_text(data,encoding='utf-8')


def save_all(folder,rows):
    with (folder/'modules.tsv').open('w',encoding='utf-8',newline='') as handle:
        writer=csv.writer(handle,delimiter='\t',lineterminator='\n')
        writer.writerow(['module','definitions','theorems','parameters','relation_parameters',
                         'explicit_assumptions','theorems_with_dependencies','skipped'])
        for m in rows:
            writer.writerow([m['module'],len(m['definitions']),len(m['theorems']),
                len(m['params']),len(m['relparams']),len(m['assumes']),
                sum(bool(t['uses']) for t in m['theorems']),m['skipped']])
    with (folder/'theorems.tsv').open('w',encoding='utf-8',newline='') as handle:
        writer=csv.writer(handle,delimiter='\t',lineterminator='\n')
        writer.writerow(['module','name','variables','premises_in_order','conclusion','explicit_dependencies'])
        for m in rows:
            for t in m['theorems']:
                writer.writerow([m['module'],t['name'],' '.join(t['variables']),
                    ', '.join(t['premises']),t['conclusion'],', '.join(t['uses'])])


def full(args,order,sources):
    out=Path(args.output)
    out.mkdir(parents=True,exist_ok=True)
    start=time.monotonic()
    rows=engine.native(sources,order,True)
    elapsed=time.monotonic()-start
    text=''.join(json.dumps(m,ensure_ascii=False,separators=(',',':'))+'\n' for m in rows)
    if any(not m['ok'] for m in rows):
        write(out,'unsuccessful.jsonl',text)
        raise ValueError('some modules failed or were not checked')
    counts=audit.audit(order,sources,rows)
    # Only now open the file containing reference decisions and aggregate counts.
    tests=args.library_dir/(engine.STEM+'_tests.json')
    spec=json.loads(tests.read_text(encoding='utf-8'))
    for k,n in spec['fullLibrary'].items():
        audit.insist(counts[k]==n,k)
    cases=accept.acceptance(spec['cases'],sources)
    audit.insist(len(cases)==41 and all(c['passed'] for c in cases),'acceptance examples')
    write(out,'checked.jsonl',text)
    write(out,'tests.json',dump(cases)+'\n')
    save_all(out,rows)
    summary=dict(specification=stage1.VERSION,counts=counts,examplesPassed=len(cases),
                 declarationChecks=counts['totalTheorems'],modules=len(rows),
                 secondsForModules=round(elapsed,3),
                 resultsSHA256=audit.checksum(out/'checked.jsonl'),
                 files={p.name:audit.checksum(p) for p in [
                   args.library_dir/(engine.STEM+'_library.js'),tests,
                   args.library_dir/(engine.STEM+'_spec_ja.md'),
                   args.library_dir/(engine.STEM+'_spec_en.md')] if p.exists()})
    write(out,'summary.json',dump(summary)+'\n')
    print(dump(summary))


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('mode',nargs='?',default='all',
                    choices=['all','stage1','stage2','run','matrix','arithmetic','replay','module','route'])
    ap.add_argument('input',nargs='?',help="literal expression, or name for module")
    ap.add_argument('-f','--file',type=Path,help="read UTF-8 input from a file")
    ap.add_argument('-l','--library-dir',type=Path,default=engine.DEFAULT)
    ap.add_argument('-o','--output',default='new-run')
    ap.add_argument('--max-steps',type=int,default=5000)
    ap.add_argument('--rebuild',action='store_true')
    args=ap.parse_args()
    if args.mode!='all':
        text=(args.file.read_text(encoding='utf-8') if args.file else
              args.input if args.input is not None else sys.stdin.read())
        if args.mode=='route':
            print(stage1.route(text));return
        if args.mode=='replay':
            print(dump(stage1.history(text.encode('utf-8'))));return
        if args.mode=='run': args.mode='stage'+str(stage1.route(text))
    if args.mode!='stage1' and (args.rebuild or not (engine.HERE/'checker').is_file()):
        subprocess.run(['sh',str(engine.HERE/'build.sh')],check=True)
    path=args.library_dir/(engine.STEM+'_library.js')
    order,sources=engine.read_dictionary(path) if path.exists() or args.mode=='all' else ([],{})
    if args.mode=='all': return full(args,order,sources)
    if args.mode=='stage2': result=engine.check(text,sources)
    elif args.mode=='stage1': result=stage1.run(text,sources,args.max_steps)
    elif args.mode=='module':
        result,=engine.native(sources,[text.strip()])
        if not result['ok']: raise ValueError(result['reason'])
    else: result=getattr(aids,args.mode)(text,sources)
    print(dump(result))


if __name__=='__main__':
    try:
        main()
    except (ValueError,RuntimeError,KeyError,TypeError,OSError,subprocess.SubprocessError) as error:
        print(str(error),file=sys.stderr)
        sys.exit(1)

