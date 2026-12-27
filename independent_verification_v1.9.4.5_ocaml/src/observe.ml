(* Candidate reader. It cannot create a K.proof. Consumers must submit
   the candidate equations to an independent run of the ordinary checker. *)
open Syntax

let read sg mode expression =
  let budget=Normal.supply 2000000 in
  let run t args=spine (Normal.wh budget (apps t args)) in
  let l=variable "_left" and r=variable "_right" in
  let view t =
    match run t [l;r] with
    | f,[] when f==l ->None
    | f,args when f==r ->Some args
    | _->raise Miss in
  let rec number v n=
    match view v with
    | None->n
    | Some [t] when n<10000-> number t(n+1)
    | _->raise Miss in
  let nat x=string_of_int(number x 0) in
  let pair t=match run t [r] with
    | f,[u;v] when f==r ->u,v
    | _->raise Miss in
  let int x=
    let s,n=pair x in
    (match view s with None->""|Some []->"-"|_->raise Miss)^nat n in
  let rational t=let a,b=pair t in "["^int a^","^int b^"]" in
  let opt read t=match view t with None->"null"|Some[x]->read x|_->raise Miss in
  let values read t=
    let rec loop v acc=match view v with
    | None->"["^join ","(List.rev acc)^"]"
    | Some[x;xs] when List.length acc<4->loop xs(read x::acc)
    | _->raise Miss in loop t [] in
  let decode=match mode with
    | "number"->nat | "optional"->opt nat
    | "indices"->values nat | "matrix"->opt(values(values rational))
    | _->reject "unknown candidate type" in
  decode(parse_term sg SM.empty expression)

