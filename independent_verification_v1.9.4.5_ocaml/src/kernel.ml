(* The only proof constructors. Context hypotheses have unique tickets.
   A conditional declaration is recorded even if discharged local premises
   have the same names. No proof object can be read from a data file. *)
open Syntax
module K : sig
  type proof
  type relation
  val inductive : string -> relation
  val close : relation -> unit
  val rules : relation -> (string * proof) list
  val rule : relation -> string -> clause -> proof
  val assumption : string -> clause -> proof
  val view : proof -> clause
  val uses : proof -> string list
  val final : clause -> proof -> unit
  val local : atom -> proof
  val convert : ?fuel:int -> atom -> proof -> proof
  val generalize : clause -> proof list -> proof -> proof
  val use : proof -> term list -> proof list -> proof
  val refl : ?fuel:int -> term -> term -> proof
  val unfold_to : term -> term -> proof
  val sym : proof -> proof
  val trans : proof -> proof -> proof
  val app : proof -> proof -> proof
  val lam : term -> proof -> proof
  val rewrite : proof -> proof list -> proof
  type branch = {terms:term list; rename:term IM.t; goal:atom;
      facts:proof list; premises:proof list; ih:proof list; equation:proof option}
  val split : relation -> induct:bool -> keep:bool -> proof -> term list ->
       atom -> proof list -> (unit -> string option) -> (string -> string list option * (branch->proof)) -> proof
end = struct
  type proof = {c:clause; hyps:clause IM.t; deps:SS.t}
  type relation = {name:string;mutable sealed:bool;mutable intro:(string*proof)list}
  let inductive n = {name=n;sealed=false;intro=[]}
  let close r = r.sealed<-true
  let rules r=r.intro
  let base c={c;hyps=IM.empty;deps=SS.empty}
  let rule r name c =
    check(not r.sealed) ("closed relation "^r.name);
    check(fst c.post=r.name && prefix (r.name^".") name) "incorrect rule prefix";
    let p=base c in r.intro<-r.intro@[name,p];p
  let assumption n c ={(base c) with deps=SS.singleton n}
  let view p=p.c
  let uses p=SS.elements p.deps
  let final c p =
    check (same_cl c p.c) "proved clause differs from declaration";
    check (IM.is_empty p.hyps) "open hypotheses at end of proof"
  let hypothesis c = {(base c) with hyps=IM.singleton (fresh()) c}
  let local a=hypothesis(unit_clause a)
  let combine c ps =
    List.fold_left (fun r p->{c;hyps=IM.union (fun _ a _->Some a)r.hyps p.hyps;
                                deps=SS.union r.deps p.deps})(base c)ps
  let unit a ps = combine (unit_clause a) ps
  let conclusion p = guard(p.c.vars=[] && p.c.pre=[]);p.c.post
  let eqn p = equ(conclusion p)
  let ticket p = match IM.bindings p.hyps with
    | [i,c] when c==p.c && SS.is_empty p.deps -> i
    | _ -> reject "expected original local assumption"
  let discharge hs p =
    {p with hyps=List.fold_left(fun m h -> IM.remove (ticket h)m)p.hyps hs}
  let independent vs p = not(IM.exists(fun _ c->in_clause vs c)p.hyps)
  let convert ?(fuel=200000) a p =
    guard(Normal.agrees ~fuel (conclusion p) a); {p with c=unit_clause a}
  let generalize c hs p =
    check(List.equal same_atom c.pre (List.map conclusion hs)) "wrong hypotheses";
    let p=discharge hs (convert c.post p) in
    check (List.for_all isvar c.vars && independent c.vars p) "escaping variable";
    {p with c}
  let use p values ps =
    guard(List.length values=List.length p.c.vars && List.for_all(fun t->t.level=0)values);
    let map=bind p.c.vars values in
    guard(List.equal Normal.agrees (List.map(sa map)p.c.pre) (List.map conclusion ps));
    unit (sa map p.c.post) (p::ps)
  let refl ?(fuel=200000) a b = guard(Normal.same ~fuel a b);unit (eq a b) []
  let unfold_to a b =
    let budget=Normal.supply 3000 in
    let rec follow n x=if x==b then unit(eq a b)[] else (
      guard(n>0); let u=Normal.expose budget x in
      guard(u!=x);follow(n-1)u) in follow 200 a
  let sym p = let a,b=eqn p in {p with c=unit_clause(eq b a)}
  let trans p q =
    let a,b=eqn p and c,d=eqn q in guard(Normal.same b c);unit(eq a d)[p;q]
  let app p q = let f,g=eqn p and a,b=eqn q in unit(eq(ap f a)(ap g b))[p;q]
  let lam v p =
    guard(isvar v && independent [v] p);
    let a,b=eqn p in unit(eq(abstract v a)(abstract v b))[p]
  let rewrite p ps =
    let r,xs=conclusion p in guard(r<>"=");
    let ys=List.map2(fun x q->let a,b=eqn q in guard(Normal.same x a);b)xs ps in
    unit (r,ys) (p::ps)
  type branch = {terms:term list; rename:term IM.t; goal:atom;
      facts:proof list; premises:proof list; ih:proof list; equation:proof option}
  let split r ~induct ~keep evidence general target context order branch =
    let rel,args=conclusion evidence in
    check (rel=r.name && r.intro<>[]) "induction needs a nonempty rule set";
    close r;
    let xs=if keep then List.map(fun _-> variable "_z")args else args in
    let all=xs@general in
    check(List.for_all isvar all && List.length (List.sort_uniq Int.compare(List.map(fun v->v.id)all))=List.length all)
      "induction requires distinct variables";
    check(not(keep && List.length xs<>1)) "term case split needs a unary relation";
    let major=rel,xs in
    let eqs=if keep then [eq (List.hd args)(List.hd xs)] else [] in
    let side=List.filter(fun p->
      in_clause all p.c && (p.c.vars<>[] || p.c.pre<>[] || not(same_atom major p.c.post)))context in
    if induct then check(List.for_all(fun p->p.c.pre=[] && p.c.vars=[])side) "higher-order induction side condition";
    let side_atoms=if induct then List.map conclusion side @ eqs else [] in
    let prove_branch (n,rule) =
      let labels,body=branch n in
      let vs=rule.c.vars in
      let terms=match labels with
       | Some ns -> check(List.length ns=List.length vs) ("branch arity for "^n); List.map variable ns
       | None -> List.map(fun x->variable(label x))vs in
      let inst=bind vs terms in
      let premises=List.map(fun a->local(sa inst a))rule.c.pre in
      let derived=use rule terms premises in
      let rename=bind xs (snd(conclusion derived)) in
      let goal=sa rename target in
      let substituted=List.map(fun p->hypothesis(sc rename p.c))side in
      let replacements=List.combine side substituted in
      let intern p=match List.assq_opt p replacements with
        | Some f->f
        | None when p.c.vars=[] && p.c.pre=[] && same_atom major p.c.post -> derived
        | None -> hypothesis p.c in
      let facts=List.map intern context in
      let extra=List.map(fun a->local(sa rename a))eqs in
      let ih=if not induct then [] else
          List.filter_map (fun premise -> let sym,values=conclusion premise in
            if sym<>rel then None else
              let at=bind xs values in
              Some(hypothesis {vars=general;pre=List.map(sa at)side_atoms;post=sa at target}))premises in
      let p=body {goal;terms;rename;facts;premises;ih;equation=List.nth_opt extra 0}
             |> convert goal in
      let needed=List.filter_map Fun.id (List.map2 (fun supplied original ->
        if supplied==derived then None
        else if IM.mem(ticket supplied)p.hyps then Some original else None)facts context) in
      let p=discharge (premises @ ih @ extra @ List.filter(fun x->x!=derived)facts) p in
      check(independent (all@terms) p) ("illegal free variable after "^n);
      (* The IH has all side conditions in its antecedent. On instantiation
         we must supply those conditions even when an individual branch
         did not use its local copy. *)
      unit target (p::needed)
    in
    let rec consume acc = function
      | [] -> List.rev acc
      | ((first,_)::_ as left) ->
        let n=Option.value ~default:first (order()) in
        let rule=match List.assoc_opt n left with Some r->r | None->reject "invalid or repeated case %s" n in
        let p=prove_branch (n,rule) in consume(p::acc) (List.remove_assoc n left) in
    let ps=consume [] r.intro in
    unit target (evidence::((if induct then side else [])@ps))
end

