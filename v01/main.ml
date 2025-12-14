open Printf
open Parser

let parse c = 
    try let lexbuf = Lexing.from_channel c in  
            program Lexer.token lexbuf 
    with Parsing.Parse_error -> failwith "Parse failure!"

let gen_expr g e =
    match e.v with
    | Int i -> printf "  push %d\n" i

let gen_stmt g = function
    | Return e ->
        gen_expr g e;
        printf "  pop rax\n";
        printf "  ret\n"

let gen_func = function
    | Fundef(name,body) ->
        printf ".globl %s\n" name;
        printf "%s:\n" name;
        List.iter (gen_stmt []) body;
        printf "  ret\n"

let gen prog =
    printf ".intel_syntax noprefix\n\n";
    List.iter gen_func prog

let _ =
    let prog = parse stdin in
    gen prog
