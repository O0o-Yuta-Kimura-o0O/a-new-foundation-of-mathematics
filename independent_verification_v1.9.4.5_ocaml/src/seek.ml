(* Search can fail or exhaust a budget. It can succeed only by building
   K.proof values and checking the resulting clause in the kernel. *)
open Syntax
open Kernel
open Context
let rec permutations = function []->[[]]|x::xs->
  let rec insert = function []->[[x]] | y::ys as l -> (x::l)::List.map(fun a->y::a)(insert ys) in
  List.concat_map insert (permutations xs)
let orders xs=if List.length xs<=3 then permutations xs else [xs;List.rev xs]
let congr p ps=List.fold_left K.app p ps
let rec solve ctx depth goal rs =
  ctx.track.requests<-ctx.track.requests+1;
  if ctx.track.requests>200000 then limit "search request limit";
  let key=goalkey goal in
  if loglevel>=3 && ctx.track.requests mod 10000=0 then debug 3 "%d searches, %s" ctx.track.requests (join " " (List.map short (snd goal)));
  if loglevel>=5 then debug 5 "solve %d %s by %s" depth (atomic goal) (show_reasons rs);
  let local exact =
    pick(fun {proof=p;_}->guard(plain p && fst(post p)=fst goal);
          if exact then guard(same_atom (post p)goal);
          attempt ctx (fun()->K.convert ~fuel:3000 goal p))ctx.locals in
  let cheap_id ()=match goal with "=", [a;b] when a==b -> reflex a | _ ->raise Miss in
  let work () =
    guard (not(List.mem key ctx.pending));
    let ctx={ctx with pending=key::ctx.pending} in
    let r=fst goal in
    let use_available ()=
      choose (fun()->local true) (fun()->
      choose (fun()->match Hashtbl.find_opt ctx.solved key with Some p->p|None->raise Miss)
        (fun()->local false)) in
    let p=if r="=" then (
       let a,b=equ goal in
       let conv ()=attempt ctx(fun()->K.refl ~fuel:(if rs=[] then 2000000 else 3000) a b) in
       choose conv (fun()->choose use_available(fun()->
        guard(depth>=0);
        if rs=[] then pick(fun(n,p)->direct ctx depth (cited n p)goal)(hints ctx.db "=")
        else equality ctx depth a b rs)))
    else (
      let listed ()=guard(rs<>[]);provided ctx depth goal rs in
      choose listed (fun()->choose use_available (fun()->ordinary ctx depth goal))) in
    let p=K.convert goal p in
    if rs=[] then Hashtbl.replace ctx.solved key p;p
  in choose cheap_id work
and apply_cite ctx depth h values =
  let c=clause h.fact in
  let rho=bind c.vars values in
  if depth<0 && c.pre<>[] then raise Miss;
  let ps=List.map2(fun a rs->let a=sa rho a in
    try solve ctx depth a rs with Miss ->
      if loglevel>=4 then debug 4 "premise of %s failed %s" h.title (atomic a);
      raise Miss)c.pre h.groups in
  let p=K.use h.fact values ps in
  if h.rev then K.sym p else p
and use_hint ctx depth ?(expand=0) ?(infer=true) h target =
  attempt ctx(fun()->
    Infer.instantiate ctx ~expand ~infer h target (apply_cite ctx (depth-1) h))
and deeper ctx depth h goal =
  let vars=(clause h.fact).vars in
  guard(vars<>[]);
  let same_names () =
    let values=List.map(fun x->
      match List.assoc_opt (label x) h.pinned with Some y->y |None->
        (match SM.find_opt (label x)ctx.env with Some y->y|None->raise Miss))vars in
    let conclusion=sa (bind vars values) (orientation h.rev(post h.fact)) in
    guard(Normal.matches conclusion goal);
    apply_cite ctx (depth-1) h values in
  choose same_names(fun()->use_hint ctx depth ~expand:40 h (`All goal))
and direct ctx depth h goal =
  let trial h =
    let a=orientation h.rev (post h.fact) in
    let expand=if (clause h.fact).vars<>[] && fst a=fst goal &&
      List.exists2(fun x y->head x==head y)(snd a)(snd goal) then 5 else 0 in
    let p=use_hint ctx depth ~expand h (`All goal) in K.convert goal p in
  choose (fun()->trial h) (fun()->guard(fst goal="=");trial {h with rev=not h.rev})
and provided ctx depth ((r,xs) as goal) rs =
  let facts=as_facts rs in
  let evid=List.filter(fun h->fst(post h.fact)=r) facts in
  let equations=List.filter(fun h->equation h.fact)facts in
  choose (fun()->choose (fun()->pick(fun h->direct ctx depth h goal)evid)(fun()->pick(fun h->deeper ctx depth h goal)evid)) (fun()->
  choose (fun()->pick(fun h->use_hint ctx depth ~expand:3 h (`All goal))evid)(fun()->
   guard(equations<>[] && depth>=0);
   let vary rev =
      let rec expose_before n x=
        let p=rewrite_sequence ctx depth rev equations x in
        if into p!=x then p else (
          guard(n>0);let u=Normal.one x in guard(x!=u);
          K.trans (K.refl x u) (expose_before(n-1)u)) in
      (* Keep untouched relation arguments in their original spelling.
         In particular, an unrelated constructor carries matching data. *)
      let ps=List.map(fun x->choose(fun()->expose_before 10 x)(fun()->reflex x))xs in
      let simplify p =
        let t=into p in
        let args=snd(spine t) in
        let rec go n x =
          if List.exists(cmp x) args then K.trans p (K.refl t x)
          else if n=0 then p else match maybe(fun()->Normal.one x)with
          | Some u when u!=x ->go (n-1)u|_->p in
        go 5 t in
      let ps=List.map simplify ps in
      let next=r,List.map into ps in
      guard(not(same_atom next goal));
      let p=solve ctx (depth-1) next (List.map(fun h->Fact h)evid) in
      K.rewrite p (List.map K.sym ps) in
   pick vary [false;true]))
and ordinary ctx depth ((r,xs)as goal) =
  let rules=match SM.find_opt r ctx.db.rels with None->[]|Some rel->K.rules rel in
  let hinted=hints ctx.db r in
  let is_good (_,p) = Infer.relevant (clause p)goal in
  let is_specific (_,p)=List.exists(fun t->isconst(head t))(snd(post p)) in
  let no_eq (_,p)=not(List.exists(fun pre->fst pre="=")(clause p).pre) in
  let exact,generic=List.filter is_good hinted |>List.partition is_specific in
  let locals=List.filter_map(fun {proof=p;_}->
    if plain p || fst(post p)<>r then None else Some("local",p))ctx.locals in
  let early,late=List.partition no_eq exact in
  let relevant,others=List.partition is_good rules in
  let try_cl ?(expand=0) (name,p)=
    guard(depth>0 || (clause p).pre=[]);let h=cited name p in
    use_hint ctx depth ~expand h (`All goal) in
  let rec spine_proof d goal =
    let r,args=goal in
    guard(d<50000);
    let rule_list=match SM.find_opt r ctx.db.rels with None->[]|Some rel->K.rules rel in
    let directly ()=pick (fun(n,p)->
      let c=clause p in guard(Infer.relevant c goal);
      Infer.instantiate ctx ~infer:false (cited n p) (`All goal) (fun values->
        let m=bind c.vars values in
        let subterms=List.concat_map(fun t->snd(spine t))args in
        let ps=List.map(fun a->
          let pre=sa m a in
          (match pre with
           | s,[x] when s<>"=" && List.exists(cmp x)subterms ->spine_proof(d+1)pre
           | _-> raise Miss)) c.pre in
        K.use p values ps))rule_list in
    choose directly (fun()->
      let args'=List.map (fun t->match t.node with
        | Const(_,Some d) when isconst(head d) && d.ground ->d
        | _->t)args in
      guard(not(eqs args args'));
      K.convert goal (spine_proof (d+1) (r,args'))) in
  let structural () = guard(List.for_all (fun t->t.ground)xs);spine_proof 0 goal in
  let rec unfold before= function
    | []->raise Miss
    | x::after->
      let rec variants count term =
        guard(count>0);
        let y=Normal.one term in guard(x!=y && y!=term);
        let newgoal=r,List.rev_append before (y::after) in
        choose(fun()->solve ctx (depth-1) newgoal [])(fun()->variants (count-1)y) in
      choose(fun()->variants 1 x)(fun()->unfold (x::before)after) in
  choose (fun()->pick (try_cl ~expand:0) (locals@early@late@relevant))
    (fun()->choose structural(fun()->
       choose (fun()->pick (try_cl ~expand:0) generic)(fun()->
         choose (fun()->guard(List.for_all(fun t->t.ground)xs);
                    pick (try_cl ~expand:3) others)
           (fun()->guard(depth>0);unfold [] xs))))
and point ctx depth reverse h x =
  guard(equation h.fact);
  let h={h with rev=reverse<>h.rev} in
  let ht=side h.rev (post h.fact) in
  let clause=clause h.fact in
  guard(not h.repeat || List.for_all(fun v->contains v ht || List.mem_assoc (label v) h.pinned)clause.vars);
  let e=if head ht==head x && List.length (snd(spine ht))=List.length(snd(spine x)) then 7 else 0 in
  let p=choose(fun()->use_hint ctx depth ~expand:e h (`First x))
      (fun()->guard(e>0 && clause.vars<>[]);use_hint ctx depth ~expand:40 h (`First x)) in
  let a,b=ends p in
  guard(x!=b && (x==a || not(Normal.test ~fuel:200 x b)));
  K.trans (K.refl x a)p
and rewrite_tree ctx depth reverse h t =
  let counter=ref 0 in
  let rec go d t =
    incr counter;guard(d<256 && !counter<=4000);
    match maybe(fun()->point ctx depth reverse h t)with
    | Some p->p
    | None->match t.node with
      | Apply(f,x)-> let a=go (d+1) f in let b=go(d+1)x in K.app a b
      | Lam u->let v=variable "_lam" in K.lam v (go(d+1)(plug u v))
      | _ ->reflex t in
  go 0 t
and exposed_rewrite ctx depth reverse h root =
  let rec near n t =
    guard(n>=0);
    let direct ()=point ctx depth reverse h t in
    let children ()=
      let f,args=spine t in guard(args<>[]);
      let ps=List.map(fun arg->choose (fun()->near(n-1)arg)(fun()->reflex arg))args in
      let p=congr (reflex f) ps in guard(into p!=t);p in
    let expand ()=
      let u=Normal.one t in
      let p=rewrite_tree ctx depth reverse h u in
      guard(into p!=u);K.trans (K.refl t u) p in
    choose direct (fun()->choose children expand) in
  let remaining=ref 300 in
  let rec go level x =
    guard(level>=0 && !remaining>0);
    decr remaining;
    let rec try_heads n t =
      let p=rewrite_tree ctx depth reverse h t in
      if into p!=t then K.trans (K.refl x t) p else (
        guard(n>0);let u=Normal.one t in guard(u!=t);try_heads(n-1)u) in
    let try_here ()=try_heads 9 x in
    let inside ()=
      let op,us=spine x in
      let ps=List.map(fun t->choose(fun()->go (level-1)t)(fun()->reflex t))us in
      let p=congr (reflex op) ps in guard(into p!=x);p in
    let unfold ()=
      let u=Normal.one x in guard(u!=x);
      let p=go (level-1)u in K.trans(K.refl x u)p in
    choose try_here (fun()->choose inside unfold)
  in choose (fun()->near 6 root) (fun()->go 10 root)
and rewrite_sequence ?(expose=false) ctx depth reverse hs x =
  let chain=ref(reflex x) and seen=Hashtbl.create 16 in
  Hashtbl.add seen x.id ();
  let apply h =
    let t=into !chain in
    let p=if expose then choose (fun()->exposed_rewrite ctx depth reverse h t) (fun()->reflex t) else rewrite_tree ctx depth reverse h t in
    let u=into p in
    if loglevel>=3 && t!=u then debug 3 "rewrite %b %b %s: %s" expose reverse h.title (format ~limit:300 u);
    if t==u || Hashtbl.mem seen u.id then false
    else (Hashtbl.add seen u.id ();chain:=K.trans !chain p;true) in
  List.iter(fun h->ignore(apply h))hs;
  let starred=List.filter(fun h->h.repeat)hs in
  let rec again n=if n>0 && List.fold_left(fun acc h->apply h || acc)false starred then again(n-1) in
  again 60;!chain
and equality ctx depth a b rs =
  let facts=as_facts rs |> List.filter(fun h->equation h.fact) in
  let ring=poly rs in
  let polynomial a b=guard ring;Ring.prove ctx (apply_cite ctx 14) a b in
  let direct_root x y=pick(fun h->direct ctx depth h (eq x y))facts in
  let recover_args ()=
    pick(fun h->
      let run h =
        let left,right=equ (orientation h.rev(post h.fact)) in
        guard((head a==head left && head b==head right) ||
              (fst (post h.fact)="=" && (head a==head left || head b==head right)));
        deeper ctx depth h (eq a b) in
      choose (fun()->run h) (fun()->run {h with rev=not h.rev}))facts in
  let endpoint () =
    guard(depth>0 && List.length facts>1 && not ring);
    pick(fun h->
      guard(plain h.fact);
      let rest=List.filter_map(function Fact c when c==h ->None|v->Some v)rs in
      let try_eq p=
        let x,y=ends p in
        if b==y && a!=x && head x==head a then
          K.trans(solve ctx (depth-1) (eq a x)rest)p
        else if a==x && b!=y && head y==head b then
          K.trans p (solve ctx (depth-1) (eq y b)rest)
        else raise Miss in
      choose(fun()->try_eq h.fact)(fun()->try_eq(K.sym h.fact))) facts in
  let link () =
    guard(List.length facts>=2 && List.length facts<=3);
    let rec connect x y = function
      | []->K.refl x y
      | [h]->direct ctx depth h (eq x y)
      | h::rest->
        let run u v =
          pick (fun rev->let p=point ctx depth rev h u in
            K.trans p (connect (into p) v rest))[false;true] in
        choose(fun()->run x y)(fun()->K.sym(run y x)) in
    pick (connect a b) (orders facts) in
  let nested_ring () =
    guard(ring && depth>0);
    let h,xs=spine a and g,ys=spine b in
    guard(h==g && xs<>[]);
    let pairs=zip xs ys in
    congr (reflex h) (List.map(fun(u,v)->solve ctx (depth-1) (eq u v) rs)pairs) in
  let data_ring () =
    guard ring;
    let rec compare d x y =
      guard(d>0);
      match maybe(fun()->attempt ctx(fun()->K.refl ~fuel:3000 x y))with
      | Some p->p
      | None->
        let pair ()=
          let f,xs=spine x and g,ys=spine y in
          guard(f==g && xs<>[]);
          congr (reflex f) (List.map(fun(a,b)->compare(d-1)a b)(zip xs ys)) in
        let weak ()=
          let u=Normal.force ~fuel:3000 x and v=Normal.force ~fuel:3000 y in
          if loglevel>=3 then debug 3 "ring data %s <> %s" (short u)(short v);
          match u.node,v.node with
          | Lam a,Lam b->let z=variable "_abstract" in
              K.convert (eq x y) (K.lam z (compare(d-1)(plug a z)(plug b z)))
          | _ ->raise Miss in
        choose(fun()->guard(d<12 && isconst(head x));polynomial x y)
          (fun()->choose weak pair) in
    attempt ctx (fun()->compare 12 a b)
  in
  let left_then_ring () =
    guard ring;
    pick(fun h->pick(fun rev->let p=point ctx depth rev h a in
          K.trans p (solve ctx (depth-1) (eq (into p)b) [Ring]))[false;true])facts in
  let rewrite_ring () =
    guard(ring && facts<>[] && depth>0);
    pick (fun rev->
      let p=rewrite_sequence ctx depth rev facts a and q=rewrite_sequence ctx depth rev facts b in
      guard(into p!=a || into q!=b);
      let r=solve ctx (depth-1) (eq(into p)(into q)) [Ring] in
      K.trans p (K.trans r (K.sym q))) [false;true] in
  let single_ring () =
    guard(ring && depth>0 && List.length facts=1);
    let h=List.hd facts in
    let rec first rev x =
      choose (fun()->point ctx depth rev h x) (fun()->
        match x.node with
        | Apply(f,arg)->
          choose(fun()->K.app(first rev f)(reflex arg))
            (fun()->K.app(reflex f)(first rev arg))
        | Lam body->let z=variable "_abstract" in K.lam z (first rev (plug body z))
        | _->raise Miss) in
    let side u v = pick(fun rev->let p=first rev u in
      K.trans p (solve ctx (depth-1) (eq(into p)v) [Ring]))[false;true] in
    choose (fun()->side a b)(fun()->K.sym(side b a)) in
  (* A directed pass through visible operations. It deliberately avoids
     forcing all arguments of a projection or the bodies of unused cases. *)
  let ordered ()=
    guard(facts<>[] && not ring);
    let chain t hs =
      let rewrite curr h =
        let pattern=side h.rev(post h.fact) in
        let f,args=spine pattern in
        let visit t =
          let rec put d x =
            guard(d>0);
            let g,us=spine x in
            let here ()=
              guard(f==g && List.length args=List.length us);
              if plain h.fact then (
                let p=reverse_if h.rev h.fact in
                guard(x!=into p);K.trans (K.refl ~fuel:300 x (from p))p)
              else (
                let p=use_hint ctx depth ~infer:false h (`First x) in
                guard(x!=into p);K.trans (K.refl ~fuel:300 x (from p))p) in
            let children ()=
              guard(us<>[]);
              let ps=List.map(fun u->choose(fun()->put (d-1)u)(fun()->reflex u))us in
              let q=congr(reflex g)ps in guard(into q!=x);q in
            choose (fun()->attempt ctx here)children in
          put 30 t in
        let rec expand k x =
          match maybe(fun()->visit x)with
          | Some p->K.trans (K.unfold_to curr x)p
          | None->guard(k>0);let u=Normal.one x in guard(x!=u);expand(k-1)u in
        let children ()=
          let g,us=spine curr in
          let ps=List.map(fun u->
            let rec loc n x =
              match maybe(fun()->visit x)with
              | Some p->K.trans (K.unfold_to u x)p
              | None->guard(n>0);loc (n-1)(Normal.one x) in
            choose(fun()->loc 4 u)(fun()->reflex u))us in
          let p=congr (reflex g)ps in guard(into p!=curr);p in
        choose (fun()->visit curr)
          (fun()->guard(plain h.fact);choose (fun()->expand 12 curr)children) in
      List.fold_left(fun p h->
        choose(fun()->
          let next=rewrite (into p) h in
          if loglevel>=2 && List.length hs>1 then debug 2 "visible %s -> %s" h.title (format ~limit:470 (into next));
          K.trans p next)(fun()->p))(reflex t)hs in
    let l=chain a facts in
    choose (fun()->K.trans l (K.refl ~fuel:3000 (into l)b))
      (fun()->let r=chain b facts in
       choose (fun()->K.trans (K.refl ~fuel:3000 a (into r)) (K.sym r))
         (fun()->K.trans l (K.trans (K.refl ~fuel:3000 (into l)(into r)) (K.sym r)))) in
  let nodes=ref 4000 and busy=Hashtbl.create 64 and dead=Hashtbl.create 64 in
  let rec bridge d x y =
    match maybe(fun()->attempt ctx (fun()->K.refl ~fuel:3000 x y))with
    | Some p->p
    | None->
     let key=x.id,y.id in
     guard(d>=0 && !nodes>0 && not(Hashtbl.mem busy key || Hashtbl.mem dead key));
     decr nodes; Hashtbl.add busy key ();
     let child=bridge(d-1) in
     let args ()=match x.node,y.node with
       | Apply(f,t),Apply(g,u)->let a=child f g in let b=child t u in K.app a b
       | Lam t,Lam u->let v=variable "_lam" in K.lam v (child (plug t v)(plug u v))
       | _ ->raise Miss in
     let reduced_ring ()=
       guard(ring && d<60);
       let op u=let h=head u in List.exists(fun ops->h==ops.add || h==ops.mul ||
         Option.fold ~none:false ~some:(cmp h)ops.succ ||
         Option.fold ~none:false ~some:(cmp h)ops.neg)ctx.db.rings in
       guard(op x || op y);polynomial x y in
     let open_heads ()=
       let f=head x and g=head y in
       let px=Normal.age f and py=Normal.age g in
       let both ()=let t=Normal.one x and u=Normal.one y in child t u in
       let left ()=child (Normal.one x)y and right ()=child x (Normal.one y) in
       let order=if f==g then [left;right;both] else if px>=py then [left;right;both] else [right;left;both] in
       pick(fun go->let p=go()in attempt ctx(fun()->K.convert(eq x y)p))order in
     let done_=maybe(fun()->
       choose(fun()->direct_root x y)(fun()->choose reduced_ring (fun()->choose args open_heads))) in
     Hashtbl.remove busy key;
     match done_ with Some p->p|None->Hashtbl.add dead key ();raise Miss in
  let directed () =
    let quota=ref 4000 and seen=Hashtbl.create 128 in
    let inspect x y =
      let hy,ys=spine y in
      let rec more n t =
        if n=0 || !quota<=0 then [] else
        match maybe(fun()->Normal.one t) with
        | Some u when u!=t ->
          let h,xs=spine u in
          let candidate=h==hy && List.length xs=List.length ys ||
             List.exists(fun k->let f=side k.rev (post k.fact) in
                  h==head f && List.length xs>=List.length(snd(spine f)))facts in
          if candidate then u::more(n-1)u else more (n-1)u
        | _ -> [] in more 60 x in
    let rec go d x y =
      guard(!quota>0 && d>0);
      match maybe(fun()->attempt ctx(fun()->K.refl ~fuel:3000 x y)) with
      | Some p->p | None->
      guard(not(Hashtbl.mem seen (x.id,y.id)));
      Hashtbl.add seen (x.id,y.id)(); decr quota;
      let child=go(d-1) in
      let focus x y =
        let f,us=spine x and g,vs=spine y in
        if loglevel>=6 then debug 6 "focus %d %s <> %s" d (short x)(short y);
        let corresponding ()=guard(f==g);let pairs=zip us vs in
          congr(reflex f) (List.map(fun(u,v)->child u v)pairs) in
        let change () =
          let relevant=List.filter(fun k->head(side k.rev(post k.fact))==f)facts in
          guard(relevant<>[]);
          let p=rewrite_sequence ctx depth false facts x in
          guard(into p!=x);K.trans p (child(into p)y) in
        choose (fun()->direct_root x y) (fun()->choose corresponding change) in
      let expand x y=pick(fun u->let p=focus u y in K.convert(eq x y)p)(inspect x y) in
      let p=choose (fun()->focus x y)
        (fun()->choose (fun()->expand x y)(fun()->K.sym(expand y x))) in
      Hashtbl.remove seen (x.id,y.id);p
    in go 60 a b
  in
  let close x y =
    choose(fun()->attempt ctx (fun()->K.refl ~fuel:200000 x y))(fun()->polynomial x y) in
  let successive expose =
    guard(facts<>[]);
    pick(fun hs->
      let left rev =rewrite_sequence ~expose ctx depth rev hs a
      and right rev=rewrite_sequence ~expose ctx depth rev hs b in
      pick (fun reverse->
        let l=left reverse in
        choose (fun()->K.trans l (close (into l)b))(fun()->
          pick (fun other->let r=right other in
          choose (fun()->K.trans (close a (into r))(K.sym r))(fun()->
            K.trans l (K.trans (close (into l)(into r))(K.sym r)))) [not reverse;reverse]))
        [false;true]) (orders facts) in
  let early ()=guard(List.length facts>=2);attempt ctx ordered in
  choose (fun()->choose early (fun()->choose (fun()->direct_root a b) (fun()->choose (fun()->choose endpoint link) recover_args))) (fun()->
  choose (fun()->choose left_then_ring (fun()->choose rewrite_ring single_ring))(fun()->
  choose (fun()->choose (fun()->polynomial a b) (fun()->choose nested_ring data_ring))(fun()->
  choose (fun()->choose (fun()->attempt ctx ordered)(fun()->guard(facts<>[]);bridge 60 a b)) (fun()->choose directed (fun()->pick successive [false;true])))))
let prove ctx goal rs =
  ctx.track.requests<-0;ctx.track.reason<-"";ctx.track.timeouts<-0;
  if loglevel>=2 then debug 2 "prove %s by %s" (atomic goal)(show_reasons rs);
  try solve ctx 14 goal rs with Miss->
    let extra=if ctx.track.timeouts=0 then "" else " (some searches inconclusive: "^ctx.track.reason^")" in
    reject "could not derive %s by [%s]%s" (atomic goal) (show_reasons rs) extra

