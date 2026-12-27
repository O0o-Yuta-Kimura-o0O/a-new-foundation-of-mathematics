(* Pattern inference proposes terms. Its results are never evidence. *)
open Syntax
open Context
type entry={meta:term list; schema:clause; cite:citation}
type state={mutable vs:term IM.t;mutable solution:term IM.t}
let flexible u t=isvar t && IM.mem t.id u.vs
let rec deref u x= match IM.find_opt x.id u.solution with Some v->deref u v|None->x
let rec apply u t=if t.ground then t else match t.node with
  | Free _ -> let q=deref u t in if q==t then t else apply u q
  | _ -> walk 0 (fun _->apply u) t
let rec open_ u t=not t.ground && match t.node with
  | Free _ -> flexible u t
  | Apply(f,x)->open_ u f || open_ u x
  | Lam t->open_ u t |_->false
let assign u x t =
  let t=apply u t in
  if t!=x then (guard(t.level=0 && not(contains x t));u.solution<-IM.add x.id t u.solution)
let restore u f g =
  let s=u.solution and v=u.vs in
  try f() with Miss-> u.solution<-s;u.vs<-v;g()
let rec unify ?(expand=0) u pat actual =
  let a=deref u pat and b=deref u actual in
  if a!=b then (
    if IM.is_empty u.vs then guard(Normal.test a b)
    else if flexible u a then assign u a b else if flexible u b then assign u b a
    else
      let shortcut () =
        let a=apply u a and b=apply u b in
        if not(open_ u a || open_ u b) then guard(Normal.test a b)
        else (
          guard(expand>0);
          let advance x=let z=Normal.one x in guard(z!=x);z in
          let again=unify ~expand:(expand-1) u in
          if expand>20 then (
            let rec until n h k t =
              guard(n>0);
              let u=advance t in
              let f,xs=spine u in
              if f==h && List.length xs=k then u else until(n-1)h k u in
            let follow target x=
              let h,xs=spine target in
              guard(isconst h);
              until 240 h (List.length xs) x in
            restore u (fun()->again a (follow a b)) (fun()->again (follow b a) b))
          else if open_ u b && not(open_ u a) then again (advance a) b else again a (advance b))
      in
      match a.node,b.node with
      | Apply(f,x),Apply(g,y) -> restore u (fun()->unify ~expand u f g;unify ~expand u x y) shortcut
      | Lam x,Lam y -> restore u (fun()->unify ~expand u x y) shortcut
      | _ -> shortcut ())
(* Bind directly visible variables throughout the atom first. Earlier
   arguments can have different defined heads and still be convertible
   once a later argument supplies the missing values. *)
let rec collect u x y =
  let a=deref u x and b=deref u y in
  if a!=b then
    if flexible u a && b.level=0 then assign u a b
    else if flexible u b && a.level=0 then assign u b a
    else match a.node,b.node with
      | Apply(_,_),Apply(_,_) when head a==head b ->
          let ps=snd(spine a) and qs=snd(spine b) in
          if List.length ps=List.length qs then List.iter2(collect u)ps qs
      | Lam x,Lam y->collect u x y
      | _->()
let align ?(expand=0) u (r,xs)(s,ys)=
  guard(r=s);
  let pairs=zip xs ys in
  let check ()=List.iter(fun(a,b)->unify ~expand u a b)pairs in
  if expand>0 && not(IM.is_empty u.vs) then
    restore u (fun()->List.iter2 (collect u)xs ys; check()) check
  else check()
let freshen u cite =
  let schema=clause cite.fact in
  let meta=List.map (fun old->let x=variable(label old) in u.vs<-IM.add x.id x u.vs;x)schema.vars in
  let rho=bind schema.vars meta in
  List.iter(fun v->match List.assoc_opt (label v) cite.pinned with None->()|Some t->assign u v t)meta;
  let schema={vars=meta;pre=List.map(sa rho)schema.pre;post=sa rho schema.post} in
  {meta;schema;cite}
let rec clues u entry =
  (* Constraints from inner proofs can determine arguments of the outer
     application. Save a checkpoint before trying each possible orientation. *)
  List.iter2 (fun premise reasons->
    let rec alternatives = function
    | []->()
    | h::rest ->
        let test rev () =
          let child=freshen u h in
          let answer=orientation rev child.schema.post in
          align ~expand:10 u answer premise;
          clues u child in
        restore u (test h.rev) (fun()->restore u (test(not h.rev)) (fun()->alternatives rest))
    in alternatives(as_facts reasons))entry.schema.pre entry.cite.groups;
  let rec solve n =
    let before=u.solution in
    List.iter(function
      | "=",[a;b] ->
         let x=apply u a and y=apply u b in
         if open_ u x <> open_ u y then
            restore u (fun()->unify ~expand:6 u x y) (fun()->())
      | _ -> ())entry.schema.pre;
    if u.solution!=before && n>0 then solve(n-1)
  in solve(List.length entry.meta)
let candidates ctx u e v =
  let known=SM.find_opt (label v) ctx.env in
  let choices=List.concat_map(fun pre->
    if not(in_atom [v](map_a (apply u)pre)) then [] else
    List.filter_map(fun {proof;_}->
      if not(plain proof) then None else
      let backup=u.solution in
      let x=maybe(fun()->align u pre (post proof);let x=apply u v in guard(not(open_ u x));x) in
      u.solution<-backup;x)ctx.locals)e.schema.pre in
  let choices=Option.to_list known @ choices in
  let choices=if choices=[] then List.map snd(SM.bindings ctx.env) else choices in
  List.fold_right(fun x acc-> if List.exists(cmp x)acc then acc else x::acc)choices []
let instantiate ctx ?(expand=0) ?(infer=true) cite target run =
  let u={vs=IM.empty;solution=IM.empty} in
  let e=freshen u cite in
  let goal=orientation cite.rev e.schema.post in
  (match target with
   | `All atom ->
      restore u (fun()->align ~expand u goal atom)(fun()->
         guard(fst goal="=" && fst atom="=");
         align ~expand u (orientation true goal) (orientation true atom))
   | `First t ->unify ~expand u (fst(equ goal)) t
   | `None -> ());
  if infer && List.exists (fun x->open_ u (apply u x)) e.meta then clues u e;
  let rec finish () =
    let values=List.map(apply u)e.meta in
    match List.find_opt (open_ u)values with
    | None->run values
    | Some _ when not infer ->raise Miss
    | Some t->
      let rec find t=let t=deref u t in
        if flexible u t then t else match t.node with
        | Apply(a,b)->choose (fun()->find a)(fun()->find b)
        | Lam b->find b|_->raise Miss in
      let v=find t in
      pick (fun x->
        let before=u.solution in
        try assign u v x;finish()with Miss->u.solution<-before;raise Miss)(candidates ctx u e v)
  in finish()
let head_match c x y =
  let h,xs=spine x and k,ys=spine y in
  List.exists (cmp h)c.vars || (h==k && List.length xs=List.length ys)
let relevant c (_,args)=List.for_all2 (head_match c) (snd c.post) args

