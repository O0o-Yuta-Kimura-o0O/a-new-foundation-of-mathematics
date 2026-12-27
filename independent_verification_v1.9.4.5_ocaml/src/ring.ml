(* §24.9. Reification produces only an application of p.same. A
   polynomial simplifier is not a primitive rule of the kernel. *)
open Syntax
open Kernel
open Context
let prove ctx establish a b =
  let db=ctx.db in
  let name n=match SM.find_opt n db.sg.symbols with Some t->t|None->raise Miss in
  let rec nat i=if i=0 then name "N0" else ap (name "S") (nat (i-1)) in
  let run ops =
    let ring=ops.neg<>None in
    let tag s=name ((if ring then "R" else "E")^s) in
    let theorem=lookup db.facts (ops.p^".same") in
    let ev=name(ops.p^(if ring then "EvalR" else "Eval")) in
    let attempt_ mode =
      let vars=ref [] in
      let variable t =
        let rec pos i = function
          | []->vars:= !vars@[t];i
          | x::xs->if Normal.test x t then i else pos(i+1) xs in
        ap (tag "V") (nat(pos 0 !vars)) in
      let rec read depth t =
        guard(depth<200);
        let go=read(depth+1) in
        let bin n a b=let x=go a in let y=go b in apps(tag n)[x;y] in
        let rec parse k s =
          let h,args=spine s in
          match args with
          | [x;y] when h==ops.add -> bin "P" x y
          | [x;y] when h==ops.mul -> bin "T" x y
          | [x] when Option.fold ~none:false ~some:(cmp h)ops.neg -> ap (tag "M") (go x)
          | [x] when Option.fold ~none:false ~some:(cmp h)ops.succ ->apps (tag "P")[go x;tag "O"]
          | _ when s==ops.zero ->tag "Z"
          | _ when s==ops.one ->tag "O"
          | _ when mode>=1 && k>0 && isconst h ->
              choose (fun()->let q=Normal.one s in guard(q!=s);parse(k-1)q)
                (fun()->unknown t)
          | _ ->unknown t
        and unknown u =
          if Normal.test u ops.zero then tag "Z" else
          if Normal.test u ops.one then tag "O" else variable u in
        parse 30 t in
      let l=read 0 a in let r=read 0 b in
      (* A cheap necessary condition only. Failure discards a search
         candidate. Equal fingerprints still require the full proof. *)
      let rec fingerprint term =
        let h,args=spine term in
        let rec serial n=if isconst n then 0 else match n.node with
          | Apply(_,m)->1+serial m | _->raise Miss in
        match label h,args with
        | ("RV"|"EV"),[x]->let n=serial x + 7 in n*7919 + n*n*137
        | ("RO"|"EO"),[]->1
        | ("RZ"|"EZ"),[]->0
        | ("RP"|"EP"),[a;b]->fingerprint a + fingerprint b
        | ("RT"|"ET"),[a;b]->fingerprint a * fingerprint b
        | "RM",[x]-> -(fingerprint x)
        | _ ->raise Miss in
      guard(fingerprint l=fingerprint r);
      let env=List.fold_right(fun x xs->apps(name "Cons")[x;xs]) !vars (name "Nil") in
      let left=apps ev [env;l] and right=apps ev [env;r] in
      let cite=cited (ops.p^".same") theorem in
      debug 4 "ring %s mode %d with %d variables" ops.p mode (List.length !vars);
      let by=Infer.instantiate ctx cite (`All(eq left right)) (fun values ->establish cite values) in
      let rec evaluate code =
        let f,args=spine code in
        let current=apps ev[env;code] in
        let step op children =
          let joined=List.fold_left K.app (reflex op)(List.map evaluate children) in
          let prefix=K.unfold_to current (from joined) in K.trans prefix joined in
        match label f,args with
        | ("RP"|"EP"),[x;y]->step ops.add [x;y]
        | ("RT"|"ET"),[x;y]->step ops.mul [x;y]
        | "RM",[x]->step (Option.get ops.neg)[x]
        | ("EZ"|"RZ"),[]->K.unfold_to current ops.zero
        | ("EO"|"RO"),[]->K.unfold_to current ops.one
        | ("EV"|"RV"),[i]->
           let rec idx t=match t.node with Apply(_,v)->1+idx v|_->0 in
           K.unfold_to current (List.nth !vars(idx i))
        | _ ->raise Miss in
      let recover original code computed =
        attempt ctx(fun()->
          choose (fun()->let p=evaluate code in
                  guard(from p==computed); K.trans p (K.refl (into p) original))
             (fun()->K.refl ~fuel:200000 computed original)) in
      let p=recover a l (from by) in let q=recover b r (into by) in
      K.trans (K.sym p) (K.trans by q)
    in pick (fun mode->attempt ctx (fun()->attempt_ mode)) [0;1]
  in pick run db.rings

