(* Local command line protocol: repeated pairs of a module name on a
   line and its byte count on the next, followed by exactly that many
   bytes and a newline. Only formal text enters the checker. *)
open Syntax
open Kernel
open Program
let quote s =
  let buf=Buffer.create 32 in
  Buffer.add_char buf '"';
  String.iter(fun c->match c with
    | '"'->Buffer.add_string buf "\\\""|'\\'->Buffer.add_string buf "\\\\"
    | '\n'->Buffer.add_string buf "\\n"|'\r'->Buffer.add_string buf "\\r"|'\t'->Buffer.add_string buf "\\t"
    | '\000'..'\031'->Printf.bprintf buf "\\u%04x" (Char.code c)
    | _->Buffer.add_char buf c)s;
  Buffer.add_char buf '"';Buffer.contents buf
let list f xs="["^join "," (List.map f xs)^"]"
let strings=list quote
let obj fields="{"^join "," (List.map (fun(s,v)->quote s^":"^v)fields)^"}"
let theorem(n,p)=let c=K.view p in obj [
  "name",quote n;"variables",strings(List.map label c.vars);
  "premises",strings(List.map atomic c.pre);"conclusion",quote(atomic c.post);
  "uses",strings(K.uses p)]
let report n m=obj["module",quote n;"ok","true";"definitions",strings m.defs;
     "params",strings m.params;"relparams",strings m.relparams;
     "assumes",strings m.assumes;"skipped",string_of_int m.skipped;
     "relations",strings m.relations;"rules",strings m.rule_names;
     "theorems",list theorem m.declarations]
let error n reason =obj["module",quote n;"ok","false";"reason",quote reason]
let read () =
  let table=ref SM.empty in
  let rec load () = match input_line stdin with
  | "" ->()
  | n->let len=int_of_string(input_line stdin) in
       let source=really_input_string stdin len in
       check(input_line stdin="")"bad record boundary";
       if SM.mem n !table then reject "duplicate module %s" n;
       table:=SM.add n source !table;load() in
  load();suite !table
let candidates table =
  let m=ensure table "<matrix>" in
  try while true do
    let request=input_line stdin in
    let mode=key request in
    try print_endline(Observe.read m.db.sg mode (strip mode request))
    with Miss|Limit _|Stack_overflow->print_endline (obj["undecided","true"])
  done with End_of_file->()
let run ()=
  let table=read() in
  if Array.length Sys.argv=2 && Sys.argv.(1)="--read-values" then candidates table else
  let failed=ref false in
  let rec loop () =match input_line stdin with
    | exception End_of_file->()
    | name ->
       let start=Sys.time() in
       (try
        let m=ensure table name in
        print_endline(report name m);
        Printf.eprintf "OK  %-20s %4d theorems %4d definitions  %.3fs\n%!" name
          (List.length m.declarations)(List.length m.defs)(Sys.time()-.start)
        with Reject s->
          print_endline(error name s);Printf.eprintf "ERR %s  %s\n%!" name s; failed:=true);
       loop() in
  loop();if !failed then exit 1
let ()=try run () with
  | Reject s->prerr_endline s;exit 2
  | End_of_file ->prerr_endline "incomplete input stream";exit 2

