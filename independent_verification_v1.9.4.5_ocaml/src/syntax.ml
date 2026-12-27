(* §23.7, §24.9.  Alphanumeric names are resolved to unique symbols.
   Bound lambda variables are de Bruijn indices; clause variables are atoms. *)
exception Reject of string
let reject fmt = Printf.ksprintf (fun s -> raise (Reject s)) fmt
exception Limit of string
let limit fmt = Printf.ksprintf (fun s -> raise (Limit s)) fmt
exception Miss
let check b msg = if not b then reject "%s" msg
let guard b = if not b then raise Miss
module SM = Map.Make(String)
module SS = Set.Make(String)
module IM = Map.Make(Int)
let words s = String.split_on_char ' ' s |> List.filter ((<>)"")
let trim = String.trim
let join = String.concat
let prefix p s = String.starts_with ~prefix:p s
let drop n s = String.sub s n (String.length s - n)
let strip p s = trim (drop (String.length p) s)
let sub s i j = String.sub s i (j-i)
let begins k s = prefix (k^" ") s
let key s = match String.index_opt s ' ' with None -> s | Some i -> sub s 0 i
let letter = function 'a'..'z'|'A'..'Z' -> true | _ -> false
let digit = function '0'..'9' -> true | _ -> false
let alnum c = letter c || digit c
let numeric s = s<>"" && String.for_all digit s
let reserved = words "use module endmodule template endtemplate rel relparam rule param assume theorem auto ring cring induction cases case as using generalizing have show absurd by compute qed"
let validate ?(dotted=false) s =
  if List.mem s reserved then reject "reserved word %s" s;
  if s="" || not(letter s.[0]) ||
     List.exists (fun p-> p="" || not(String.for_all alnum p))
       (if dotted then String.split_on_char '.' s else [s])
  then reject "invalid name %S" s;
  s
let dn s = validate ~dotted:true s
let simple s = validate s
let names s = match words s with [] -> reject "names required" | l -> List.map simple l
let closing = function '('->')' | '['->']' | '{'->'}' | _->'\000'
let parenth s =
  let rec next i stack =
    if i = String.length s then reject "unclosed group in %s" s;
    let c = s.[i] in
    match c,stack with
    | ('('| '['|'{'),_ -> next (i+1) (closing c::stack)
    | (')'| ']'|'}'),x::tail when c=x -> if tail=[] then i else next (i+1) tail
    | (')'| ']'|'}'),_ -> reject "unmatched %c in %s" c s
    | _ -> next (i+1) stack
  in
  if s="" || closing s.[0]='\000' then reject "expected a group here: %s" s;
  let i=next 0 [] in trim(sub s 1 i),trim(drop (i+1) s)
let first_index s matches =
  let rec go i = if i=String.length s || matches s.[i] then i else go(i+1) in go 0
let split sep s =
  let n=String.length s and k=String.length sep in
  let rec go i last stack acc =
    if i=n then (if stack<>[] then reject "unclosed group in %s" s; List.rev(trim(sub s last n)::acc))
    else if stack=[] && i+k<=n && s.[i]=sep.[0] && sub s i (i+k)=sep then
      go (i+k) (i+k) [] (trim(sub s last i)::acc)
    else match s.[i],stack with
    | (('('|'['|'{') as c),_ -> go (i+1) last (closing c::stack) acc
    | ((')'|']'|'}') as c),x::xs when c=x -> go(i+1) last xs acc
    | (')'|']'|'}'),_ -> reject "unmatched closing symbol in %s" s
    | _ -> go(i+1) last stack acc
  in go 0 0 [] []
let bisect sep s = match split sep s with
  | [l;r] when l<>"" && r<>"" -> l,Some r
  | [l] when l<>"" -> l,None
  | _ -> reject "bad use of %s in %s" sep s
let require sep s = match bisect sep s with a,Some b -> a,b | _->reject "missing %s in %s" sep s
let cleanup text =
  let skipped=ref 0 in
  let replace a b s = Str.global_substitute (Str.regexp_string a) (fun _->b) s in
  let lines=replace "\r\n" "\n" text |> replace "\t" " " |> replace "　" " " |> replace " " " "
    |> String.split_on_char '\n' in
  let line s =
    let s=try sub s 0 (Str.search_forward (Str.regexp "--\\|//") s 0) with Not_found -> s in
    let s=replace "λ" "\\" s in
    if String.exists (fun c-> c<' ' || c>'~') s then reject "non-printable or non-ASCII text %s" s;
    if numeric(trim s) then (incr skipped;"") else s in
  let items=List.map line lines |> join " " |> String.split_on_char ';'
            |> List.map(fun s -> join " " (words s)) |> List.filter ((<>)"") in
  items,!skipped

(* Terms are immutable apart from reduction caches. Reusing a hash entry
   checks the actual children, even on a hash collision. *)
type term = {id:int; node:node; level:int; ground:bool; hash:int;
             mutable beta:term option; mutable weak:term option}
and node =
 | Index of int | Free of string | Const of string * term option
 | Lam of term | Apply of term * term
let serial = ref 0
let fresh () = incr serial; !serial
let make node level ground hash =
  {node; id=fresh(); level; ground; hash=hash land max_int; beta=None; weak=None}
let variable s = make (Free s) 0 false 0
let constant s body = make (Const(s,body)) 0 (Option.fold ~none:false ~some:(fun t->t.ground) body) 0
let label t=match t.node with Free n|Const(n,_)->n |_->reject "expected a symbol"
let isvar t=match t.node with Free _ -> true |_->false
let isconst t=match t.node with Const _ -> true |_->false
let cmp a b = a==b
let eqs a b=List.equal cmp a b
module W=Weak.Make(struct
  type t=term
  let hash t=t.hash
  let equal a b=match a.node,b.node with
    | Index i,Index j -> i=j
    | Lam x,Lam y -> x==y
    | Apply(x,t),Apply(y,u)-> x==y && t==u
    | _ -> false
end)
let pool=W.create 131071
let intern t=W.merge pool t
let index n = intern (make (Index n) (n+1) true (n*59))
let lam t=intern(make (Lam t) (max 0 (t.level-1)) t.ground (t.id*8191+1))
let ap f x=intern(make (Apply(f,x)) (max f.level x.level) (f.ground && x.ground)
                   ((f.id*2654435761) lxor (x.id*97531)))
let apps=List.fold_left ap
let spine t =
  let rec go a x = match x.node with Apply(f,u)->go (u::a) f |_-> x,a in go [] t
let rec head t=match t.node with Apply(f,_)->head f | _ -> t
let rec contains v t = t==v || not t.ground && match t.node with
  | Apply(f,x) -> contains v f || contains v x
  | Lam u -> contains v u | _ -> false
let has_any vs t = not t.ground && List.exists(fun v -> contains v t)vs
let walk depth fn t =
  match t.node with
  | Lam u -> let v=fn (depth+1) u in if v==u then t else lam v
  | Apply(a,b)-> let f=fn depth a and x=fn depth b in if f==a && x==b then t else ap f x
  | _ -> t
let shift by t =
  let rec go d t = if t.level<=d then t else match t.node with
    | Index i -> index(i+by) | _ -> walk d go t in
  if by=0 then t else go 0 t
let plug body arg =
  let rec go d t = if t.level<=d then t else match t.node with
    | Index i -> if i=d then shift d arg else index(i-1)
    | _ -> walk d go t in go 0 body
let abstract v t =
  let rec go d t = if t==v then index d else if t.ground then t else walk d go t in
  check (isvar v && t.level=0) "invalid abstraction"; lam(go 0 t)
let subst table t =
  let rec go d t =
    if t.ground then t else match t.node with
    | Free _ -> (match IM.find_opt t.id table with None -> t | Some x -> shift d x)
    | _ -> walk d go t in
  if IM.is_empty table then t else go 0 t
let bind vs xs = List.fold_left2 (fun e v x-> IM.add v.id x e) IM.empty vs xs
let format ?(limit=1000000) t =
  let buf=Buffer.create 100 in
  let put s = if Buffer.length buf < limit then Buffer.add_string buf s in
  let rec go ctx t =
    if Buffer.length buf < limit then match t.node with
    | Const(n,_)|Free n -> put n
    | Index i -> put (try List.nth ctx i with Failure _ -> "#"^string_of_int i)
    | Lam b-> let n="_"^string_of_int(List.length ctx) in
      put "(λ";put n;put ".";go(n::ctx)b;put ")"
    | Apply(f,a) -> put "(";go ctx f;put " ";go ctx a;put ")" in
  go [] t; if Buffer.length buf>=limit then Buffer.add_string buf "..."; Buffer.contents buf
let short = format ~limit:160
type atom = string * term list
type clause = {vars:term list; pre:atom list; post:atom}
let eq a b = "=", [a;b]
let unit_clause post = {vars=[];pre=[];post}
let equ = function ("=",[a;b])->a,b | _ -> raise Miss
let atomic (s,xs) = if s="=" then join " = " (List.map format xs)
  else join " " (s::List.map format xs)
let clause_text c = (if c.vars=[] then "" else "("^join " " (List.map label c.vars)^") ")
    ^(if c.pre=[] then "" else join ", " (List.map atomic c.pre)^" => ")^atomic c.post
let same_atom (r,a) (s,b) = s=r && eqs a b
let same_cl a b = eqs a.vars b.vars && List.equal same_atom a.pre b.pre && same_atom a.post b.post
let map_a f (s,xs) = s,List.map f xs
let sa tab = map_a (subst tab)
let sc tab c =
  let t=List.fold_left (fun t v->IM.remove v.id t) tab c.vars in
  {c with pre=List.map (sa t)c.pre;post=sa t c.post}
let in_atom vs (_,xs) = List.exists(has_any vs) xs
let in_clause vs c =
  let vs= List.filter (fun x->not(List.exists(cmp x)c.vars)) vs in
  in_atom vs c.post || List.exists(in_atom vs)c.pre

type signature_ = {symbols:term SM.t; arities:int SM.t; origins:int SM.t}
let empty_sig={symbols=SM.empty;arities=SM.empty;origins=SM.empty}
let lookup m name = match SM.find_opt name m with Some x ->x |None-> reject "unknown name %s" name
let find_const sg = lookup sg.symbols
let parse_term sg locals s =
  let n=String.length s and i=ref 0 in
  let peek () = if !i<n then s.[!i] else '\000' in
  let space () = while peek()=' ' do incr i done in
  let need c= space();if peek()<>c then reject "expected %c in %s at %d" c s !i;incr i in
  let symbol ()=space();let k= !i in while alnum(peek()) do incr i done;
    simple(sub s k !i) in
  let rec parse ctx =
    space();
    if peek()='\\' then (incr i;let v=symbol() in need '.';lam(parse (v::ctx)))
    else
      let rec more t=space();match peek() with
        | '\\' -> ap t (parse ctx)
        | '(' | 'a'..'z' | 'A'..'Z' -> more (ap t (atom ctx))
        | _ -> t in more (atom ctx)
  and atom ctx =
    space();
    if peek()='(' then (incr i;let b=parse ctx in need ')';b)
    else
      let nm=symbol() in
      let rec get j=function
        | v::rest -> if v=nm then index j else get (j+1) rest
        | [] -> (match SM.find_opt nm locals with Some v->v|None->find_const sg nm) in
      get 0 ctx in
  let t=parse [] in space();if !i<>n then reject "unread term suffix in %s" s;t
let parse_atom sg locals s =
  let parse=parse_term sg locals in
  match bisect "=" s with
  | a,Some b -> let x=parse a and y=parse b in eq x y
  | a,None ->
    (match split " " a with
    | r::xs -> let n=lookup sg.arities (simple r) in
      if List.length xs<>n then reject "%s requires %d arguments, got %s" r n a;
      r,List.map parse xs
    | [] -> reject "atom required")
type statement={name:string; body:clause; aliases:string option list; scope:term SM.t}
let statement sg locals s =
  let lhs,rhs=require ":" s in
  let ix=first_index lhs (fun c->c=' '||c='(') in
  let name=dn(sub lhs 0 ix) in
  let rec scan vs pre env s =
    if s="" then (
      let premises,post=match bisect "=>" rhs with
        | x,None -> [],x
        | x,Some y -> List.map (fun a -> None,parse_atom sg env a) (split "," x),y in
      let aliases,pre=List.split(List.rev_append pre premises) in
      {name;body={vars=List.rev vs;pre;post=parse_atom sg env post};aliases;scope=env})
    else let () = check(prefix "(" s) "binder requires parentheses" in
      let group,rest=parenth s in
      let ns,kind=bisect ":" group in
      match kind with
      | Some k when SM.find_opt k sg.arities<>Some 1 ->
        let a=parse_atom sg env k in scan vs ((Some(dn ns),a)::pre) env rest
      | _ ->
        let vs,pre,env=List.fold_left (fun (vs,p,e) n->
          if List.exists(fun v->label v=n)vs then reject "duplicate variable %s" n;
          let v=variable n in v::vs,(match kind with None->p|Some r->(None,(r,[v]))::p),SM.add n v e)
          (vs,pre,env)(names ns) in
        scan vs pre env rest in
  scan [] [] locals (trim(drop ix lhs))

