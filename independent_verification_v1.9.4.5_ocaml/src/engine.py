"""Data boundary for the independent verifier. Never load a JS runtime."""
from pathlib import Path
import json, re, subprocess, sys

HERE = Path(__file__).resolve().parent
STEM = 'lambda_interpreter_v1.9.4.5'
DEFAULT = HERE.parent.parent / 'interpreter_v1.9.4.5'


def unique(pairs):
    out = {}
    for k,v in pairs:
        if k in out:
            raise ValueError("duplicate JSON key: " + k)
        out[k] = v
    return out


def read_dictionary(path):
    """Extract only the two serialized data fields specified in 24.9."""
    s = Path(path).read_text(encoding="utf-8")
    decoder = json.JSONDecoder(object_pairs_hook=unique)
    def field(name):
        i = re.search(r"\b" + name + r"\s*:\s*Object\.freeze\(\s*",s)
        if not i:
            raise ValueError("missing data for " + name)
        return decoder.raw_decode(s,i.end())[0]
    entries, sources = field("order"), field("sources")
    order = [m if isinstance(m, str) else m["name"] for m in entries]
    if len(order)!=len(set(order)) or set(order)!=set(sources):
        raise ValueError("order and module dictionary disagree")
    if any(not re.fullmatch(r'[a-zA-Z][a-zA-Z0-9.]*',n) or not isinstance(b,str)
           for n,b in sources.items()):
        raise ValueError("invalid module names or source types")
    return order, sources


def encode(sources, requests):
    buf=bytearray()
    for n,body in sources.items():
        if not n or '\n' in n or '\r' in n:
            raise ValueError('invalid record name')
        data=body.encode()
        buf.extend((n+'\n'+str(len(data))+'\n').encode())
        buf.extend(data)
        buf.append(10)
    buf.append(10)
    for n in requests:
        buf.extend((n+'\n').encode())
    return bytes(buf)


def native(sources, requests, verbose=False, timeout=None):
    p=subprocess.run([str(HERE/'checker')],input=encode(sources,requests),
        stdout=subprocess.PIPE,stderr=None if verbose else subprocess.PIPE,
        timeout=timeout)
    if p.returncode not in (0,1):
        raise RuntimeError((p.stderr or b'').decode() or 'checker interrupted (%s)'%p.returncode)
    rows=[json.loads(line) for line in p.stdout.splitlines()]
    if [m['module'] for m in rows]!=requests or bool(p.returncode)!=any(not m['ok'] for m in rows):
        raise RuntimeError("incomplete or inconsistent response from kernel")
    return rows


def check(text, sources=None, **kwargs):
    sources = dict(sources or {})
    sources['<input>']=text
    row, = native(sources,['<input>'], **kwargs)
    if not row['ok']:
        raise ValueError(row['reason'])
    return row

