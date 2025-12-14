open Printf
open Parser

let defines = ref []
let structs = ref []
let parse c = 
    defines := [];
    structs := [];
    try let lexbuf = Lexing.from_channel c in  
            program Lexer.token lexbuf 
    with Parsing.Parse_error -> failwith "Parse failure!"

let rec type_alignof = function
    | TVoid -> failwith "type_alignof: type size cannot be determined"
    | TPtr _ | TLong -> 8
    | TChar -> 1
    | TInt -> 4
    | TStruct _ -> failwith "todo"

let rec type_sizeof = function
    | TVoid -> failwith "type_sizeof: type size cannot be determined"
    | TPtr(_) | TLong -> 8
    | TChar -> 1
    | TInt -> 4
    | TStruct(x) ->
        match List.assoc x !structs with
        | None -> failwith (sprintf "type_sizeof: not found struct %s define" x)
        | Some(ms)-> 
            let (sz, al) = List.fold_left (fun (sz, al) (_, t) ->
                let size = type_sizeof t + sz in
                let align = type_alignof t in
                let al = if al < align then align else al in
                if sz mod align = 0 then (size, al) else
                let padding = align - sz mod align in
                (padding + size, al)
            ) (0, 0) ms in
            if sz mod al = 0 then sz else
            let padding = al - sz mod al in
            padding + sz

let type_ptr_shift_width = function
    | TPtr(TChar) -> 0
    | TPtr(TInt) -> 2
    | TPtr(_) -> 3
    | _ -> failwith "type_ptr_shift_width: type is not a pointer"

let check_params params =
    List.iter(fun (t,n)->
        if t = TVoid then
            failwith "var_decl: invalid type for variable"
    ) params

let rec preproc e =
    let f e1 e2 = preproc e1, preproc e2 in
    match e.v with
    | Int i -> {v=Int i}
    | Add(e1,e2) -> let e1,e2 = f e1 e2 in {v=Add(e1,e2)}
    | Sub(e1,e2) -> let e1,e2 = f e1 e2 in {v=Sub(e1,e2)}
    | Mul(e1,e2) -> let e1,e2 = f e1 e2 in {v=Mul(e1,e2)}
    | Div(e1,e2) -> let e1,e2 = f e1 e2 in {v=Div(e1,e2)}
    | Mod(e1,e2) -> let e1,e2 = f e1 e2 in {v=Mod(e1,e2)}
    | Eq(e1,e2) -> let e1,e2 = f e1 e2 in {v=Eq(e1,e2)}
    | Ne(e1,e2) -> let e1,e2 = f e1 e2 in {v=Ne(e1,e2)}
    | Lt(e1,e2) -> let e1,e2 = f e1 e2 in {v=Lt(e1,e2)}
    | Le(e1,e2) -> let e1,e2 = f e1 e2 in {v=Le(e1,e2)}
    | Assign(e1,e2) -> let e1,e2 = f e1 e2 in {v=Assign(e1,e2)}
    | Var x when List.mem_assoc x !defines ->
        preproc (List.assoc x !defines)
    | Var x -> {v=Var x}
    | Call(e,es) ->
        let e = preproc e in
        let es = List.map preproc es in
        {v=Call(e,es)}
    | Str(x) ->
        {v=Str(x)}
    | Ref(e) ->
        let e = preproc e in
        {v=Ref(e)}
    | Deref(e) ->
        let e = preproc e in
        {v=Deref(e)}
    | Sizeof(t) -> preproc {v=Int(type_sizeof t)}

type gen_mode = GEN_LVAL | GEN_RVAL

let gen_func_prologue (n,g) params ast =
    printf "  # gen_func_prologue\n";
    printf "  push rbp\n";
    printf "  mov rbp, rsp\n";
    let rec f = function
        | n,(t,e)::es,m::ms ->
            printf "  push %s\n" m;
            let n1,rs = f (n+1,es,ms) in
            (n1,(e,n)::rs)
        | n,[], _ -> n,g
        | _,_, [] -> failwith "gen_func_prologue: too many params"
    in
    f (n,params, ["rdi";"rsi";"rdx";"rcx";"r8";"r9"])

let gen_func_epilogue g =
    printf "  # gen_func_epilogue\n";
    printf "  mov rsp, rbp\n";
    printf "  pop rbp\n";
    printf "  ret\n"

let strs = ref []
let label = ref 0
let gen_new_label g =
    incr label;
    !label
let labels = ref []

let rec gen_expr g gen_mode e =
    let f e1 e2 ss =
        printf "  # gen_binary_expr\n";
        gen_expr g gen_mode e1;
        gen_expr g gen_mode e2;
        List.iter (printf "  %s\n") ("pop rdi"::"pop rax"::ss@["push rax"]);
    in
    let f2 e1 e2 ss =
        printf "  # gen_assign_expr\n";
        gen_expr g GEN_LVAL e1;
        gen_expr g GEN_RVAL e2;
        List.iter (printf "  %s\n") ("pop rdi"::"pop rax"::ss);
    in
    match e.v with
    | Int i ->
        printf "  # gen_int_expr\n";
        printf "  push %d\n" i
    | Add(e1,e2) -> f e1 e2 ["add rax, rdi"]
    | Sub(e1,e2) -> f e1 e2 ["sub rax, rdi"]
    | Mul(e1,e2) -> f e1 e2 ["imul rax, rdi"]
    | Div(e1,e2) -> f e1 e2 ["cqo";"idiv rdi"]
    | Mod(e1,e2) -> f e1 e2 ["cqo";"idiv rdi";"mov rax, rdx"]
    | Eq(e1,e2) -> f e1 e2 ["cmp rax, rdi";"sete al";"movzb rax, al"]
    | Ne(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setne al";"movzb rax, al"]
    | Lt(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setl al";"movzb rax, al"]
    | Le(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setle al";"movzb rax, al"]
    | Assign(e1,e2) -> f2 e1 e2 ["mov [rax], rdi";"push rdi"]
    | Var x ->
        let node_idx = List.assoc x g in
        let offset = 8 + node_idx * 8 in
        printf "  # gen_lvar\n";
        printf "  mov rax, rbp\n";
        printf "  sub rax, %d\n" offset;
        printf "  push rax\n";
        if gen_mode = GEN_RVAL then begin
            printf "  pop rax\n";
            printf "  push [rax]\n"
        end
    | Call({v=Var name},es) ->
        printf "  # gen_func_call\n";
        List.iter (gen_expr g GEN_RVAL) es;
        let rec f r = function
            | e::es,m::ms -> f (m::r) (es,ms)
            | [], _ -> r
            | _, [] -> failwith "gen_func_call: too many args"
        in
        let rs = f [] (es, ["rdi";"rsi";"rdx";"rcx";"r8";"r9"]) in
        List.iter (printf "  pop %s\n") rs;
        printf "  mov rax, 0\n";
        printf "  call %s\n" name;
        printf "  push rax\n";
    | Call(e,es) ->
        failwith "gen_func_call: too many args"
    | Str(x) ->
        printf "  # gen_str_expr\n";
        printf "  lea rax, [rip + .Lstr__%d]\n" (List.length !strs);
        printf "  push rax\n";
        strs := x :: !strs
    | Ref(e) ->
        printf "  # gen_ref_expr\n";
        gen_expr g GEN_LVAL e
    | Deref(e) ->
        printf "  # gen_deref_expr\n";
        gen_expr g GEN_RVAL e;
        if gen_mode = GEN_RVAL then begin
            printf "  pop rax\n";
            printf "  push [rax]\n"
        end
    | _ -> failwith "unreachable"

let gen_expr g gen_mode e =
    let e = preproc e in
    gen_expr g gen_mode e

let rec gen_stmt g = function
    | Return e ->
        printf "  # gen_return_stmt\n";
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n";
        gen_func_epilogue g
    | VarDecl(t,name) ->
        if t = TVoid then
            failwith "var_decl: invalid type for variable"
    | Block body ->
        List.iter (gen_stmt g) body
    | Expr e ->
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n"
    | If(e,s1,s2) ->
        printf "  # gen_if_stmt\n";
        let label = gen_new_label g in
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n";
        printf "  cmp rax, 0\n";
        printf "  je .Lelse%d\n" label;
        gen_stmt g s1;
        printf "  jmp .Lend%d\n" label;
        printf ".Lelse%d:\n" label;
        begin match s2 with
        | Some s -> gen_stmt g s
        | None -> ()
        end;
        printf ".Lend%d:\n" label
    | For(e1,e2,e3,s) ->
        printf "  # gen_for_stmt\n";
        let label = gen_new_label g in
        labels := label :: !labels;
        gen_expr g GEN_RVAL e1;
        printf ".Lbegin%d:\n" label;
        gen_expr g GEN_RVAL e2;
        printf "  pop rax\n";
        printf "  cmp rax, 0\n";
        printf "  je .Lend%d\n" label;
        gen_stmt g s;
        printf ".Lcontinue%d:\n" label;
        gen_expr g GEN_RVAL e3;
        printf "  pop rax\n";
        printf "  jmp .Lbegin%d\n" label;
        printf ".Lend%d:\n" label;
        labels := List.tl !labels
    | Continue ->
        printf "  # gen_continue_stmt\n";
        printf "  jmp .Lcontinue%d\n" (List.hd !labels)
    | Break ->
        printf "  # gen_break_stmt\n";
        printf "  jmp .Lend%d\n" (List.hd !labels)

let rec find_vars g body =
    List.fold_left (fun (n,env) e ->
        match e with
        | VarDecl(t,name) when not (List.mem_assoc name env) ->
            (n+1,(name,n)::env)
        | Block body -> find_vars (n,env) body
        | For(_,_,_,s) -> find_vars (n,env) [s]
        | If(_,s1,s2) ->
            let g = find_vars (n,env) [s1] in
            begin match s2 with
            | None -> g
            | Some s -> find_vars g [s]
            end
        | _ -> (n,env)
    ) g body

let gen_func = function
    | Fundef(_,name,params,body) ->
        check_params params;
        printf ".globl %s\n" name;
        printf "%s:\n" name;
        labels := [];
        let n,g = gen_func_prologue (0,[]) params body in
        let n,g = find_vars (n,g) body in
        printf "  sub rsp, %d\n" (32*8);
        (* printf "  sub rsp, %d\n" (n*8); *)
        List.iter (gen_stmt g) body;
        gen_func_epilogue g;
        printf "\n"
    | Fundecl(_,name,params) ->
        check_params params
    | Define(x,e) -> defines := (x,e)::!defines
    | StructDecl x -> structs := (x,None)::!structs
    | StructDef(x,xs) -> structs := (x,Some xs)::!structs

let gen prog =
    printf ".intel_syntax noprefix\n\n";
    List.iter gen_func prog;
    let ss = List.rev !strs in
    List.iteri(fun i s ->
        printf ".Lstr__%d:\n" i;
        printf "  .string %s\n\n" s
    ) ss

let _ =
    let prog = parse stdin in
    gen prog
