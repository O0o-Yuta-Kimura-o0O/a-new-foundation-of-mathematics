"""Separate, post-verification comparison with the public acceptance cases."""
import json
import sys
from pathlib import Path
import stage1, engine


def execute(mode,text,sources,limit=5000):
    try:
        if mode=='route':
            return {'stage':stage1.route(text)}
        if mode=='replay':
            return stage1.verifyTrace(text)
        if mode=='stage1':
            results=stage1.run(text,sources,limit)['expressions']
            if len(results)==1 and 'ok' in results[0]:
                rec=results[0]
                return dict(ok=rec['ok'],leftStatus=rec['left']['status'],
                            rightStatus=rec['right']['status'],leftTrace=rec['left']['trace'])
            if not all(r['replay']['valid'] and r['status']=='normal-form' for r in results):
                return dict(rejected='computation')
            return dict(normalForms=[r['term'] for r in results])
        if mode=='stage2':
            checked=engine.check(text,sources)
            return dict(accepted=True,theorems={t['name']:t['uses'] for t in checked['theorems']})
        if mode in ('matrix','arithmetic'):
            import aids
            return getattr(aids,mode)(text,sources)
        raise RuntimeError('unknown test mode')
    except ValueError as e:
        message=str(e)
        if mode=='stage2': return dict(accepted=False,reason=message)
        reason='syntax'
        for cause,category in [('cyclic','cycle'),('forward','forward-reference'),
                               ('unknown module','unknown-module'),('shape','shape')]:
            if cause in message: reason=category
        return dict(rejected=reason,reason=message)


def acceptance(cases,sources,include_aids=True):
    records=[]
    for c in cases:
        if not include_aids and c['mode'] in ('matrix','arithmetic'): continue
        actual=execute(c['mode'],c['input'],sources,c.get('maxSteps',5000))
        expected=c['expect']
        fields={k:actual[k] for k in expected if k in actual}
        ok=json.dumps(expected,sort_keys=True)==json.dumps(fields,sort_keys=True)
        row=dict(id=c['id'],mode=c['mode'],passed=ok,observed=fields)
        if 'skipped' in actual: row['skipped']=actual['skipped']
        if 'reason' in actual: row.update(reason=actual['reason'])
        if 'program' in actual: row.update(program=actual['program'])
        if not ok:
            row.update(expected=expected)
            print('FAIL',row,file=sys.stderr)
        records.append(row)
    return records

if __name__=='__main__':
    folder=Path(sys.argv[1]) if len(sys.argv)>1 else engine.DEFAULT
    spec=json.loads((folder/(engine.STEM+'_tests.json')).read_text())
    order,sources=engine.read_dictionary(folder/(engine.STEM+'_library.js'))
    records=acceptance(spec['cases'],sources,'--kernel-only' not in sys.argv)
    print(json.dumps(records,ensure_ascii=False,indent=2))
    print('%d / %d tests passed'%(sum(t['passed'] for t in records),len(records)),file=sys.stderr)
    sys.exit(0 if all(t['passed'] for t in records) else 1)

