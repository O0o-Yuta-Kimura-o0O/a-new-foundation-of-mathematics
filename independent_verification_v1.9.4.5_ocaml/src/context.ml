open Syntax
open Kernel

type algebra = {p:string; add:term; mul:term; neg:term option; zero:term; one:term; succ:term option}
type db = {sg:signature_;facts:K.proof SM.t;rels:K.relation SM.t;
           hints:(string*K.proof) list SM.t; rings:algebra list}
let empty = {sg=empty_sig;facts=SM.empty;rels=SM.empty;hints=SM.empty;rings=[]}
let clause=K.view
let post p=(clause p).post
let plain p = let c=clause p in c.vars=[] && c.pre=[]
let ends p = equ(post p)
let from p=fst(ends p)
let into p=snd(ends p)
let equation p = fst(post p)="="
let reflex t=K.refl t t
let reverse_if rev p=if rev then K.sym p else p
let choose f g=try f() with Miss ->g()
let rec pick f = function
  | [] -> raise Miss | x::xs -> (try f x with Miss->pick f xs)
let maybe f = try Some(f())with Miss->None
let zip a b = if List.length a=List.length b then List.combine a b else raise Miss
let rec indexed_map i f = function []-> []|x::xs -> let v=f i x in v::indexed_map (i+1) f xs
let hints db s=Option.value ~default:[] (SM.find_opt s db.hints)
let suggest db name proof =
  let r=fst(post proof) in
  if List.mem_assoc name (hints db r) then db else
  {db with hints=SM.add r ((name,proof)::hints db r) db.hints}
let register db name proof =
  let db={db with facts=SM.add name proof db.facts} in
  let c=clause proof and (r,xs)=post proof in
  if r<>"=" && (List.exists (fun t->isconst(head t)) xs ||
    (List.for_all(fun a->fst a<>"=" && fst a<>r)c.pre && List.for_all(fun v->in_atom [v]c.post)c.vars))
    then suggest db name proof else db

type local = {names:string list;proof:K.proof}
type tracker = {mutable requests:int; mutable reason:string; mutable timeouts:int}
type context={db:db;locals:local list;env:term SM.t;pending:(string*int list)list;
              track:tracker; solved:((string*int list),K.proof)Hashtbl.t}
let fresh_context db={db;env=SM.empty;locals=[];pending=[];track={requests=0;reason="";timeouts=0};
                      solved=Hashtbl.create 128}
let extend ctx ?(env=ctx.env) locals={ctx with env;locals=locals@ctx.locals;solved=Hashtbl.create 128}
let named names proof={names;proof}
let localize ctx name p=extend ctx [named [name]p]
let goalkey(r,xs)=r,List.map (fun x->x.id)xs
let attempt ctx f=try f() with
  | Limit m -> ctx.track.reason<-m;ctx.track.timeouts<-ctx.track.timeouts+1;raise Miss
  | Stack_overflow -> ctx.track.reason<-"host stack exhausted";ctx.track.timeouts<-ctx.track.timeouts+1;raise Miss
let get ctx name=match List.find_opt (fun x->List.mem name x.names)ctx.locals with
  | Some x->x.proof |None->lookup ctx.db.facts name
let term ctx=parse_term ctx.db.sg ctx.env
let atom ctx=parse_atom ctx.db.sg ctx.env
let relation ctx n=match SM.find_opt n ctx.db.rels with Some rel->rel |None->reject "%s is not inductive" n

type reason=Ring | Fact of citation
and citation={title:string; fact:K.proof; rev:bool; repeat:bool;
              pinned:(string*term)list; groups:reason list list}
let cited ?(rev=false) ?(repeat=false) title fact =
  {title;fact;rev;repeat;pinned=[];groups=List.map(fun _->[])(clause fact).pre}
let rec reasons ctx s=split "," s |> List.filter_map(fun text->
  if text="compute" then None else if text="ring" then Some Ring else
  let rev=prefix "<-" text in
  let w=if rev then strip "<-" text else text in
  let i=first_index w (fun c->c='*'||c='{'||c='['||c=' ') in
  let title=dn(sub w 0 i) and rest=trim(drop i w) in
  let fact=get ctx title in
  let c=clause fact and repeat=prefix "*" rest in
  let rest=if repeat then strip "*" rest else rest in
  let pinned,rest=if prefix "{" rest then (
    let a,b=parenth rest in
    let lst=split "," a |> List.map(fun v->
      let n,t=require ":=" v in
      if not(List.exists(fun x->label x=n)c.vars) then reject "unknown argument %s to %s" n title;
      n,term ctx t) in
    check (List.length lst=List.length(List.sort_uniq String.compare(List.map fst lst))) "duplicate substitution";
    lst,b) else [],rest in
  let groups=if rest="" then List.map(fun _->[])c.pre
    else (check (prefix "[" rest)"expected premise reasons";
      let a,b=parenth rest in
      check(b="") ("unread reason "^b);
      let lists=List.map (reasons ctx) (split "|" a) in
      if List.length lists=List.length c.pre then lists else
      let rec fill ps ls=match ps,ls with
        | [],[]->[]
        | (r,_)::ps,_ when r<>"=" -> []::fill ps ls
        | _::ps,g::gs ->g::fill ps gs
        | _ ->reject "wrong number of reasons for %s" title in fill c.pre lists) in
  Some(Fact{title;fact;rev;repeat;pinned;groups}))
let as_facts = List.filter_map (function Fact c -> Some c | Ring -> None)
let orientation rev = function ("=",[a;b]) when rev -> eq b a |a->a
let side rev a=let x,y=equ a in if rev then y else x
let poly=List.exists(function Ring->true|_->false)
let show_reasons rs=join "," (List.map (function Ring->"ring"|Fact h->h.title)rs)
let loglevel=try int_of_string(Sys.getenv "TRACE") with _->0
let debug level f = if loglevel>=level then Printf.eprintf ("%!" ^^ f ^^ "\n%!") else Printf.ifprintf stderr f

