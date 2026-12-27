(* Definitional equality. No eta, coinduction or host arithmetic. *)
open Syntax
type budget={mutable fuel:int;mutable hits:int}
let supply n={fuel=n;hits=20*n}
let spend b =
  b.fuel<-b.fuel-1;if b.fuel<0 then limit "conversion steps exhausted"
let reuse b =
  b.hits<-b.hits-1;if b.hits<0 then limit "cache access allowance exhausted"
let fix=
  let sub=lam(ap (index 1) (ap (index 0) (index 0))) in lam(ap sub sub)
let body t = match t.node with
  | Const(_,Some ({node=Apply({node=Const(_,Some y);_},g);_})) when y==fix -> Some(ap g t)
  | Const(_,b) -> b
  | _ -> None
let age t=match t.node with Const(_,Some _) -> t.id | _ -> 0

(* Weak head with beta only, or with both delta and beta. Computing
   f in (f x) separately memoizes intermediate applied functions. *)
let rec beta b t = match t.node with
  | Apply(f,x) ->
     (match t.beta with
     | Some r -> reuse b; r
     | None ->
       let fn=beta b f in
       let r=match fn.node with
         | Lam m -> spend b; beta b (plug m x)
         | _ -> if fn==f then t else ap fn x in
       t.beta<-Some r; r)
  | _->t
let expose b t =
  let t'=beta b t in
  let h,xs=spine t' in
  match body h with
  | None -> if t==t' then raise Miss else t'
  | Some d -> spend b;beta b (apps d xs)
let one t = try expose(supply 3000)t with Limit _->raise Miss
let rec wh b t =
  match t.weak with
  | Some r->reuse b;r
  | None ->
    let result=match t.node with
    | Apply(f,x) ->
       let fn=wh b f in
       (match fn.node with
       | Lam m -> spend b; wh b (plug m x)
       | _ -> if fn==f then t else ap fn x)
    | Const(_,Some _) -> spend b; wh b (Option.get(body t))
    | _ -> t in
    t.weak<-Some result;result
let force ?(fuel=200000) t = wh (supply fuel)t
module Pairs = Hashtbl.Make(struct
  type t=int * int
  let equal (i,j)(x,y)= i=x && j=y
  let hash (i,j)=((i*17489) lxor (j*7919)) land max_int
end)
let good=Pairs.create 8192
let reset ()=Pairs.clear good
let same ?(fuel=200000) a b =
  if a==b then true else
  let closed=a.ground && b.ground && a.level=0 && b.level=0 in
  let bank=supply fuel and busy=Pairs.create 16 and unequal=Pairs.create 64 in
  let rec prove a b =
    if a==b then true else
    let k=if a.id<b.id then (a.id,b.id) else (b.id,a.id) in
    if Pairs.mem good k then (reuse bank;true)
    else if Pairs.mem busy k || Pairs.mem unequal k then false
    else (
      Pairs.add busy k ();
      let solved=
        let a'=beta bank a and b'=beta bank b in
        if a'!=a || b'!=b then prove a' b' else
        let f,xs=spine a and g,ys=spine b in
        let p=age f and q=age g in
        if f==g && (if p>0 && closed then eqs xs ys else List.equal prove xs ys) then true
        else if p>0 && q>0 && a.ground && b.ground then
          prove (wh bank a) (wh bank b)
        else if p>0 && q>0 then (
          let x=if p>=q then expose bank a else a in
          let y=if q>=p then expose bank b else b in
          prove x y)
        else if p>0 then prove (wh bank a) b
        else if q>0 then prove a (wh bank b)
        else match a.node,b.node with
          | Lam u,Lam v ->
             (* The common innermost index serves as the same fresh,
                rigid variable on both sides. All ambient indices on
                either side refer to the same enclosing binders. *)
             prove u v
          | _ -> false in
      Pairs.remove busy k;
      if solved then (if Pairs.length good > 350000 then reset (); Pairs.replace good k ())
      else if Pairs.length unequal<100000 then Pairs.replace unequal k ();
      solved)
  in prove a b
let test ?(fuel=3000) a b = try same ~fuel a b with Limit _ | Stack_overflow -> false
let agrees ?(fuel=200000) (r,xs) (s,ys) = r=s && List.equal (same ~fuel)xs ys
let matches ?(fuel=3000) (r,xs) (s,ys)= r=s && List.equal (test ~fuel) xs ys

