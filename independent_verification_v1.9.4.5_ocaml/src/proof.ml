(* Proof text and lexical scopes. Commands are consumed exactly once. *)
open Syntax
open Kernel
open Context
open Seek
type cursor=string list ref
let next cur=match !cur with []->reject "unexpected end of proof"|x::xs->cur:=xs;x
let peek cur=match !cur with []->"" |x::_->x
let stop cur=match key(peek cur)with "case"|"qed"|""->true|_->false
let finish cur = if next cur<>"qed" then reject "qed required"
let reason_text ctx=function Some s->reasons ctx s|None->[]
let extend_stmt ctx stmt =
  let hs=List.map K.local stmt.body.pre in
  let slots=List.map2(fun n p ->named (Option.to_list n)p)stmt.aliases hs in
  extend ctx ~env:stmt.scope slots,hs
let by_absurd ctx goal text =
  let witness=match bisect " by " text with
    | name,None when not(String.contains name '=')->get ctx (dn name)
    | a,rs->prove ctx (atom ctx a)(reason_text ctx rs) in
  let discriminate a b =
    let rec select depth w =
      guard(depth<24);
      let x,y=ends w in
      let v=variable "_sel" in
      let const f=lam(shift 1 f) in
      let candidates=[a;b;const a;const b;const(const a);const(const b)] in
      let cases c d=abstract v (apps v [c;d]) in
      let try_selector f =
        let p=K.app (reflex f) w in
        choose(fun()->attempt ctx(fun()->K.convert(eq a b)p))
          (fun()->attempt ctx(fun()->K.convert(eq a b)(K.sym p))) in
      let separate ()=
        let rec peel env x y =
          let x=Normal.force ~fuel:3000 x and y=Normal.force ~fuel:3000 y in
          match x.node,y.node with
          | Lam u,Lam v ->
            guard(List.length env<32);let z=variable "_argument" in
            peel (z::env) (plug u z) (plug v z)
          | _ ->List.rev env,spine x,spine y in
        let env,(f,xs),(g,ys)=peel [] x y in
        guard(List.exists(cmp f)env && List.exists(cmp g)env);
        let ignore_args xs t=List.fold_left(fun a _->const a)t xs in
        let project h=List.fold_left(fun p v->K.app p (reflex(h v)))w env in
        if f!=g then
          let p=project(fun z->if z==f then ignore_args xs a else if z==g then ignore_args ys b else lam(index 0)) in
          K.convert(eq a b)p
        else
          pick(fun (i,(left,right))->
            guard(not(Normal.test left right));
            let select_arg=List.fold_left(fun h _->lam h)(index(List.length xs-1-i))xs in
            let p=project(fun z->if z==f then select_arg else lam(index 0)) in
            select(depth+1)p)(List.mapi(fun i p->i,p)(zip xs ys)) in
      let project ()=
        let pred=cases (lam(index 0)) (lam(index 0)) in
        let p=K.app (reflex pred) w in
        let u=Normal.force ~fuel:3000 (from p) and z=Normal.force ~fuel:3000(into p) in
        guard (u!=x && z!=y && u!=z);
        select(depth+1) (K.convert(eq u z)p) in
      choose separate (fun()->choose(fun()->pick(fun c->pick(fun d->try_selector(cases c d))candidates)candidates)project)
    in select 0 witness in
  let rec inhabit blocked r =
    let original ()=pick(fun {proof;_}->guard(plain proof && fst(post proof)=r);proof)ctx.locals in
    choose original (fun()->
      guard(not(List.mem r blocked));
      let rules=match SM.find_opt r ctx.db.rels with None->[] | Some rel->K.rules rel in
      pick(fun (_,p)->
        let c=clause p in
        let values=List.map(fun v->
          pick(function
            | q,[x] when x==v && q<>"=" ->
              (match post(inhabit (r::blocked)q)with _,[t]->t |_->raise Miss)
            | _->raise Miss)c.pre)c.vars in
        apply_cite ctx 14 (cited "constructor" p) values)(rules@hints ctx.db r)) in
  match goal with
  | "=",[a;b]->discriminate a b
  | r,xs->let proof=inhabit [] r in
           K.rewrite proof (List.map2 discriminate (snd(post proof))xs)
let rec statement_proof cur ctx stmt why =
  let sub,hs=extend_stmt ctx stmt in
  let g=stmt.body.post in
  let result=match why with
    | Some s ->by cur sub g s
    | None ->let p=block cur sub g in finish cur;p in
  K.generalize stmt.body hs result
and block cur ctx g =
  if stop cur then prove ctx g [] else
  let command=next cur in
  if loglevel>=3 then debug 3 "step %s" command;
  match key command with
  | "have" ->
    let declaration,rs=bisect " by " (strip "have" command) in
    let stmt=statement ctx.db.sg ctx.env declaration in
    let p=statement_proof cur ctx stmt rs in
    block cur (localize ctx stmt.name p)g
  | "show" ->
    let t,rs=bisect " by " (strip "show" command) in
    let h=atom ctx t in
    check(Normal.agrees h g) ("incorrect show "^t);
    let p=match rs with None->block cur ctx h|Some s->by cur ctx h s in
    K.convert g p
  | "by" ->by cur ctx g (strip "by" command)
  | "induction"|"cases"->branches cur ctx g command None
  | "absurd"->by_absurd ctx g (strip "absurd" command)
  | "=" ->
    let a,b=equ g in
    let rec link p item =
      let t,rs=bisect " by " (strip "=" item) in
      let rhs=term ctx t in
      let q=prove ctx (eq(into p)rhs) (reason_text ctx rs) in
      let result=K.trans p q in
      if key(peek cur)="=" then link result (next cur)
      else K.trans result (K.refl rhs b) in
    link (reflex a) command
  | _ -> reject "unrecognized proof item %s" command
and by cur ctx g text =
  if begins "absurd" text then by_absurd ctx g (strip "absurd" text)
  else if begins "induction" text || begins "cases" text then
    let head,rs=bisect " using " text in branches cur ctx g head (Some(Option.value ~default:"compute" rs))
  else prove ctx g (reasons ctx text)
and branches cur ctx g command auto =
  let induct=key command="induction" in
  let subject,extra=bisect " generalizing " (strip (key command) command) in
  let general=match extra with None->[]|Some ns->List.map(lookup ctx.env)(names ns) in
  let evidence,keep=match bisect ":" subject with
    | t,Some r->prove ctx (simple r,[term ctx t]) [],true
    | x,None when SM.mem x ctx.env ->
       let v=lookup ctx.env x in
       (match List.find_opt(fun h->let r,xs=post h.proof in
         plain h.proof && eqs [v]xs && SM.mem r ctx.db.rels)ctx.locals with
        | Some h->h.proof,false|None->reject "no inductive premise for %s" x)
    | text,None when String.contains text ' ' -> let a=atom ctx text in prove ctx a [],false
    | n,None ->get ctx (dn n),false in
  let rel=relation ctx (fst(post evidence)) in
  let ctxps=List.map(fun l->l.proof)ctx.locals in
  let order () = match auto with Some _->None|None->
    if not(begins "case" (peek cur)) then reject "missing case of %s at %s" (fst(post evidence))(peek cur);
    Some(key(strip "case"(peek cur))) in
  let branch n =
    let params,aliases,why=match auto with
      | Some s ->None,[],Some s
      | None->
        let input=next cur in
        let before,why=bisect " by " (strip "case" input) in
        let decl,aliases=bisect " as " before in
        let vars=strip n decl in
        let args=if vars="" then None else Some(names vars) in
        let aliases=match aliases with None->[]|Some text->List.map dn (words text) in
        args,aliases,why in
    params,(fun (b:K.branch)->
      let env=SM.map (subst b.rename)ctx.env in
      let env=List.fold_left(fun env t->SM.add(label t)t env)env b.terms in
      let outer=List.map2 (fun l proof->{l with proof})ctx.locals b.facts in
      let premises=indexed_map 1(fun i p-> named ["p"^string_of_int i]p)b.premises in
      let num=List.length b.ih in
      let ih=indexed_map 1(fun i p->named((if num=1 then ["ih"]else [])@["ih"^string_of_int i])p)b.ih in
      let eqs=List.map (named ["e"]) (Option.to_list b.equation) in
      let alias_slots=if num>0 then ih else if eqs<>[] then eqs else premises in
      let alias=if aliases=[] then [] else
        (check(List.length alias_slots=List.length aliases) ("wrong number of aliases for "^n);
         List.map2(fun s h->named [s] h.proof)aliases alias_slots) in
      let bc={ctx with env;locals=alias@(if aliases<>[] then [] else eqs)@ih@premises@outer;solved=Hashtbl.create 128} in
      try match why with None->block cur bc b.goal |Some s->by cur bc b.goal s
      with Reject s->reject "case %s: %s" n s | Miss->reject "case %s: inference did not close" n) in
  K.split rel ~induct ~keep evidence general g ctxps order branch

