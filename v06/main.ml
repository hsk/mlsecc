open Printf
open Parser

let parse c = 
    try let lexbuf = Lexing.from_channel c in  
            program Lexer.token lexbuf 
    with Parsing.Parse_error -> failwith "Parse failure!"

let rec gen_expr g e =
    let f e1 e2 ss =
        gen_expr g e1;
        gen_expr g e2;
        List.iter (printf "  %s\n") ("pop rdi"::"pop rax"::ss@["push rax"]);
    in
    match e.v with
    | Int i -> printf "  push %d\n" i
    | Add(e1,e2) -> f e1 e2 ["add rax, rdi"]
    | Sub(e1,e2) -> f e1 e2 ["sub rax, rdi"]
    | Mul(e1,e2) -> f e1 e2 ["imul rax, rdi"]
    | Div(e1,e2) -> f e1 e2 ["cqo";"idiv rdi"]
    | Mod(e1,e2) -> f e1 e2 ["cqo";"idiv rdi";"mov rax, rdx"]
    | Eq(e1,e2) -> f e1 e2 ["cmp rax, rdi";"sete al";"movzb rax, al"]
    | Ne(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setne al";"movzb rax, al"]
    | Lt(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setl al";"movzb rax, al"]
    | Le(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setle al";"movzb rax, al"]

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
