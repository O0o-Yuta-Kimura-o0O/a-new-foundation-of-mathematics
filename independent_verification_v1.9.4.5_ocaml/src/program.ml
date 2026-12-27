open Syntax
open Kernel
open Context
open Proof

type unit_info={db:db; declarations:(string*K.proof)list;defs:string list;
  params:string list;relparams:string list;assumes:string list;skipped:int;
  rule_names:string list;relations:string list}
type compiled = {body:string;mutable status:status;mutable scope:compiled SM.t}
and status=Ready of unit_info | Pending | Unseen | Failed of string
let suite sources =
  let table=SM.map (fun body->{body;status=Unseen;scope=SM.empty}) sources in
  SM.iter(fun _ m->m.scope<-table)table;table
let fresh_name db n =
  if SM.mem n db.sg.symbols || SM.mem n db.sg.arities || SM.mem n db.facts
    then reject "name in use: %s" n
let add_symbol db nm body =
  fresh_name db nm;
  {db with sg={db.sg with symbols=SM.add nm (constant nm body) db.sg.symbols}}
let add_rel db nm k abstract =
  fresh_name db nm;
  {db with sg={db.sg with arities=SM.add nm k db.sg.arities;
                         origins=SM.add nm (fresh()) db.sg.origins};
           rels=if abstract then db.rels else SM.add nm (K.inductive nm)db.rels}
let import db other =
  let sg=db.sg in
  SM.iter(fun k v->match SM.find_opt k sg.symbols with Some t when t==v->() |_->fresh_name db k)other.sg.symbols;
  SM.iter(fun k v->match SM.find_opt k db.facts with Some t when t==v->() |_->fresh_name db k)other.facts;
  SM.iter(fun k v->
    match SM.find_opt k sg.arities with
    | Some n when n=v && SM.find k sg.origins=SM.find k other.sg.origins ->()
    | _->fresh_name db k)other.sg.arities;
  SM.iter(fun _ r->K.close r)other.rels;
  let merge a b=SM.union(fun _ v _ ->Some v)a b in
  let sg={symbols=merge sg.symbols other.sg.symbols;arities=merge sg.arities other.sg.arities;
          origins=merge sg.origins other.sg.origins} in
  let hints=SM.union(fun _ a b->Some(List.filter(fun(n,_)->not(List.mem_assoc n a)) b@a))
      db.hints other.hints in
  let rings=List.filter(fun op->not(List.exists(fun h->h.p=op.p)db.rings))other.rings@db.rings in
  {sg;hints;rings;rels=merge db.rels other.rels;facts=merge db.facts other.facts}
let register_ring db comm s =
  let ops=words s in
  let p,terms=match ops with []->reject "missing algebra"|p::names->dn p,List.map(find_const db.sg)names in
  ignore(lookup db.facts (p^".same"));
  let add,mul,neg,zero,one,last=match comm,terms with
   | true,a::m::b::z::o::tl ->a,m,Some b,z,o,tl
   | false,a::m::z::o::tl ->a,m,None,z,o,tl
   | _->reject "incomplete algebra" in
  let succ=match last with []->None|[x]->Some x|_->reject "too many operations" in
  {db with rings={p;add;mul;neg;zero;one;succ}::db.rings}
let module_list s =let l=words(String.map (function ','->' '|c->c)s)in
  check(l<>[])"module name required";List.map dn l
let read_module cur =
  let rec read depth acc =
    let s=next cur in
    match key s with
    | "endmodule"->check(s="endmodule")"bad endmodule";
      if depth=0 then join "; " (List.rev acc) else read(depth-1)(s::acc)
    | "module"->read (depth+1)(s::acc)
    | _->read depth (s::acc) in read 0 []
let rec ensure table n =
  let m=lookup table n in
  match m.status with
  | Pending->reject "cyclic import of %s" n
  | Failed s-> reject "dependency %s failed: %s" n s
  | Ready d->d
  | Unseen->
    m.status<-Pending;
    (try let d=process m.scope n m.body in m.status<-Ready d;d
     with Reject s->m.status<-Failed s;raise(Reject s))
and process table origin text =
  let items,skipped=cleanup text in
  let cur=ref items and table=ref table and db=ref empty and imports=ref SS.empty in
  let declarations=ref [] and defs=ref [] and params=ref [] and relparams=ref [] and assumes=ref [] in
  let rule_names=ref [] and relations=ref [] in
  let save r n=r:=n::!r in
  let command s =
    let d= !db and tag=key s in
    let rest=strip tag s in
    match tag with
    | "module" ->
       let name=dn rest in
       check(not(SM.mem name !table))("duplicate module "^name);
       let body=read_module cur in
       let m={body;scope= !table;status=Unseen} in
       table:=SM.add name m !table;m.scope<- !table;
       ignore(ensure !table name)
    | "use" ->
      List.iter (fun n->if not(SS.mem n !imports)then(
        let m=ensure !table n in db:=import !db m.db;imports:=SS.add n !imports))(module_list rest)
    | "param" ->List.iter(fun n->db:=add_symbol !db n None;save params n)(names rest)
    | "rel"|"relparam"->
       (match words rest with
       | [n;k] when numeric k && k.[0]<>'0' ->
         let k=match int_of_string_opt k with None->reject "bad arity"|Some v->v in
         db:=add_rel d (simple n) k (tag="relparam");
         save (if tag="relparam" then relparams else relations)n
       | _ ->reject "invalid relation declaration")
    | "rule"|"theorem"|"assume" ->
       let header,why=bisect " by " rest in
       let stmt=statement d.sg SM.empty header in
       let n=stmt.name and c=stmt.body in fresh_name d n;
       (match tag with
        | "rule" ->
          check(why=None)"rule with proof";
          let rel=lookup d.rels (fst c.post) in
          let p=K.rule rel n c in db:={d with facts=SM.add n p d.facts};save rule_names n
        | "assume" ->
          check(why=None)"assumption with proof";
          db:=register d n (K.assumption n c);save assumes n
        | _->
          debug 1 "checking %s/%s (%d)" origin n (List.length !declarations+1);
          let p=statement_proof cur (fresh_context d) stmt why in
          K.final c p;
          db:=register d n p;save declarations (n,p))
    | "auto" ->
       let facts=words rest in check(facts<>[])"missing auto fact";
       List.iter(fun n->db:=suggest !db (dn n)(lookup d.facts n))facts
    | "ring"|"cring"->db:=register_ring d (tag="cring") rest
    | _->
       let n,body=require " = " s in
       let v=parse_term d.sg SM.empty body in
       db:=add_symbol d (simple n) (Some v);save defs n
  in
  while !cur<>[] do
    let s=next cur in
    let report reason =
      let text=if String.length s>600 then sub s 0 600^"..." else s in
      reject "%s after %d theorem(s), at %s\n%s" origin (List.length !declarations) text reason in
    try command s with
     | Reject msg->report msg
     | Limit msg->report ("resource limit: "^msg)
     | Miss ->report "unsatisfied kernel or search condition"
     | Stack_overflow ->report "host stack exhausted"
  done;
  {db= !db;declarations=List.rev !declarations;defs=List.rev !defs;
   params=List.rev !params;relparams=List.rev !relparams;assumes=List.rev !assumes;skipped;
   relations=List.rev !relations;rule_names=List.rev !rule_names}

