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
    | TFun _ -> failwith "todo"

let rec type_sizeof = function
    | TVoid -> failwith "type_sizeof: type size cannot be determined"
    | TPtr(_) | TLong -> 8
    | TChar -> 1
    | TInt -> 4
    | TFun _ -> failwith "todo"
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

let check_params params =
    List.iter(fun (t,n)->
        if t = TVoid then
            failwith "var_decl: invalid type for variable"
    ) params

let funs = ref []

let type_offsetof ty name =
    match ty with
    | TStruct x ->
        let rec f offset ms =
            match ms with
            | [] -> failwith ("type_offsetof: member not found "^name^" in struct "^x)
            | (x,t)::ms ->
                let align = type_alignof t in
                let offset = offset + if offset mod align = 0 then 0 else
                    align - offset mod align
                in
                if x = name then offset else
                f (offset+type_sizeof t) ms
        in
        (match List.assoc x !structs with
        | Some members -> f 0 members
        | None -> failwith "error")
    | _ -> failwith "error"

let type_member_typeof ty name =
    match ty with
    | TStruct x ->
        (match List.assoc x !structs with
        | Some members -> List.assoc name members
        | None -> failwith "error")
    | _ -> failwith "error"

let rec typing g e =
    let f e1 e2 = typing g e1, typing g e2 in
    match e.v with
    | Int i -> {t=TInt;v=Int i}
    | Add(e1,e2) ->
        let e1,e2 = f e1 e2 in
        let t = match e1.t, e2.t with
        | TPtr _, _ -> e1.t
        | _, TPtr _ -> e2.t
        | _,_ -> TInt
        in
        {t;v=Add(e1,e2)}
    | Sub(e1,e2) ->
        let e1,e2 = f e1 e2 in
        let t = match e1.t, e2.t with
        | TPtr _, _ -> e1.t
        | _,_ -> TInt
        in
        {t;v=Sub(e1,e2)}
    | Mul(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Mul(e1,e2)}
    | Div(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Div(e1,e2)}
    | Mod(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Mod(e1,e2)}
    | Eq(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Eq(e1,e2)}
    | Ne(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Ne(e1,e2)}
    | Lt(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Lt(e1,e2)}
    | Le(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Le(e1,e2)}
    | Assign(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=Assign(e1,e2)}
    | LAnd(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=LAnd(e1,e2)}
    | LOr(e1,e2) -> let e1,e2 = f e1 e2 in {t=e1.t;v=LOr(e1,e2)}
    | Not(e) -> let e = typing g e in {t=TInt;v=Not(e)}
    | Var x when List.mem_assoc x !defines ->
        typing g (List.assoc x !defines)
    | Var x when List.mem_assoc x g -> let t,_= List.assoc x g in {t=t;v=Var x}
    | Var x -> failwith ("not found variable type "^x)
    | Call({v=Var x;t},es) ->
        let es = List.map (typing g) es in
        {t=List.assoc x !funs;v=Call({v=Var x;t},es)}
    | Call(e,es) ->
        failwith "gen_func_call: too many args"
    | Str(x) ->
        {t=TPtr TChar;v=Str(x)}
    | Ref(e) ->
        let e = typing g e in
        {t=TPtr e.t;v=Ref(e)}
    | Deref(e) ->
        let t,e = match typing g e with
            | {t=TPtr t;v=e} -> t,e
            | _ -> failwith "todo"
        in
        {t=t;v=Deref({t=TPtr t;v=e})}
    | Sizeof(t) -> typing g {t=TInt;v=Int(type_sizeof t)}
    | Member(e,x) when  List.mem_assoc x !defines ->
        begin match List.assoc x !defines with
        | {v=Var(n)} -> typing g {t=e.t;v=Member(e,n)}
        | _ -> failwith "syntax error"
        end
    | Member(e,x) ->
        let t,e = match typing g e with
            | {t=TPtr t;v=e} -> t,e
            | _ -> failwith "todo"
        in
        let offset = type_offsetof t x in
        let ot = type_member_typeof t x in
        {t=ot;v=Deref({t=TPtr ot;v=Add({t=TPtr ot;v=e},{t=TInt;v=OffsetOf(offset)})})}
    | OffsetOf i -> failwith "unreachable"

type gen_mode = GEN_LVAL | GEN_RVAL

let gen_func_prologue (n,g) params ast =
    printf "  # gen_func_prologue\n";
    printf "  push rbp\n";
    printf "  mov rbp, rsp\n";
    let rec f = function
        | n,(t,e)::es,m::ms ->
            printf "  push %s\n" m;
            let n1,rs = f (n+1,es,ms) in
            (n1,(e,(t,n))::rs)
        | n,[], _ -> n,g
        | _,_, [] -> failwith "gen_func_prologue: too many params"
    in
    f (n,params, ["rdi";"rsi";"rdx";"rcx";"r8";"r9"])

let gen_func_epilogue g =
    printf "  # gen_func_epilogue\n";
    printf "  mov rsp, rbp\n";
    printf "  pop rbp\n";
    printf "  ret\n"

let gen_lval2rval ty =
    let size = type_sizeof ty in
    printf "  pop rax\n";
    (if size = 1 then printf "  movsx rax, BYTE PTR [rax]\n"
    else if size = 4 then printf "  movsxd rax, DWORD PTR [rax]\n"
    else printf "  mov rax, [rax]\n");
    printf "  push rax\n"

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
        let ss = match type_sizeof(e1.t) with
        | 1 -> "mov BYTE PTR [rax], dil"::ss
        | 4 -> "mov DWORD PTR [rax], edi"::ss
        | _ -> "mov [rax], rdi"::ss
        in
        List.iter (printf "  %s\n") ("pop rdi"::"pop rax"::ss);
    in
    let f3 e1 e2 ss =
        let ss = match e1,e2 with
            | {t=TPtr _}, {v=OffsetOf _} -> ss
            | {t=TPtr t}, _ ->
                sprintf "imul rdi, %d" (type_sizeof t) :: ss
            | {v=OffsetOf _},{t=TPtr _} -> ss
            | _,{t=TPtr t} ->
                sprintf "imul rdi, %d" (type_sizeof t) :: ss
            | _ -> ss
        in
        f e1 e2 ss
    in
    let f4 e1 e2 m =
        printf "  # gen_binary_expr\n";
        printf "  # gen_logical_expr\n";
        let label = gen_new_label g in
        gen_expr g GEN_RVAL e1;
        printf "  pop rax\n";
        printf "  cmp rax, 0\n";
        printf "  je .Lelse%d\n" label;
        if not m then begin
            printf "  push 1\n";
            printf "  jmp .Lend%d\n" label;
            printf ".Lelse%d:\n" label
        end;
        gen_expr g GEN_RVAL e2;
        if m then begin
            printf "  jmp .Lend%d\n" label;
            printf ".Lelse%d:\n" label;
            printf "  push 0\n"
        end;
        printf ".Lend%d:\n" label
    in
    match e.v with
    | Int i ->
        printf "  # gen_int_expr\n";
        printf "  push %d\n" i
    | OffsetOf i ->
        printf "  # gen_offsetof\n";
        printf "  push %d\n" i
    | Add(e1,e2) -> f3 e1 e2 ["add rax, rdi"]
    | Sub(e1,e2) -> f3 e1 e2 ["sub rax, rdi"]
    | Mul(e1,e2) -> f e1 e2 ["imul rax, rdi"]
    | Div(e1,e2) -> f e1 e2 ["cqo";"idiv rdi"]
    | Mod(e1,e2) -> f e1 e2 ["cqo";"idiv rdi";"mov rax, rdx"]
    | Eq(e1,e2) -> f e1 e2 ["cmp rax, rdi";"sete al";"movzb rax, al"]
    | Ne(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setne al";"movzb rax, al"]
    | Lt(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setl al";"movzb rax, al"]
    | Le(e1,e2) -> f e1 e2 ["cmp rax, rdi";"setle al";"movzb rax, al"]
    | Assign(e1,e2) -> f2 e1 e2 ["push rdi"]
    | LAnd(e1,e2) -> f4 e1 e2 true
    | LOr(e1,e2) -> f4 e1 e2 false
    | Not(e) ->
        printf "  # gen_unary_expr\n";
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n";
        printf "  mov rdi, 0\n";
        printf "  cmp rax, rdi\n";
        printf "  sete al\n";
        printf "  movzb rax, al\n";
        printf "  push rax\n";
    | Var x ->
        let _,node_idx = List.assoc x g in
        let offset = 8 + node_idx * 8 in
        printf "  # gen_lvar\n";
        printf "  mov rax, rbp\n";
        printf "  sub rax, %d\n" offset;
        printf "  push rax\n";
        if gen_mode = GEN_RVAL then begin
            gen_lval2rval e.t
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
        let label = gen_new_label g in
        printf "  mov rax, rsp\n";
        printf "  and rax, 15\n";
        printf "  cmp rax, 0\n";
        printf "  je .Laligned%d\n" label;
        printf "  mov rax, 0\n";
        printf "  sub rsp, 8\n";
        printf "  call %s\n" name;
        printf "  add rsp, 8\n";
        printf "  push rax\n";
        printf "  jmp .Lend%d\n" label;
        printf ".Laligned%d:\n" label;
        printf "  mov rax, 0\n";
        printf "  call %s\n" name;
        printf "  push rax\n";
        printf ".Lend%d:\n" label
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
            match e.t with
            | TPtr(t) ->
                gen_lval2rval t
            | _ -> failwith "type error"
        end
    | _ -> failwith "unreachable"

let gen_expr g gen_mode e =
    let e = typing g e in
    gen_expr g gen_mode e

let rec gen_stmt g = function
    | Return (Some e) ->
        printf "  # gen_return_stmt\n";
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n";
        gen_func_epilogue g
    | Return None ->
        printf "  # gen_return_stmt\n";
        gen_func_epilogue g
    | VarDecl(t,name,None) -> ()
    | VarDecl(t,name,Some e) ->
        let e = {t;v=Assign({t;v=Var name},e)} in
        gen_expr g GEN_RVAL e;
        printf "  pop rax\n"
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
        begin match e1 with
        | Some e1 ->
            gen_expr g GEN_RVAL e1;
            printf "  pop rax\n"
        | _ -> ()
        end;
        printf ".Lbegin%d:\n" label;
        begin match e2 with
        | Some e2 ->
            gen_expr g GEN_RVAL e2;
            printf "  pop rax\n";
            printf "  cmp rax, 0\n";
            printf "  je .Lend%d\n" label;
        | None -> ()
        end;
        gen_stmt g s;
        printf ".Lcontinue%d:\n" label;
        begin match e3 with
        | Some e3 ->
            gen_expr g GEN_RVAL e3;
            printf "  pop rax\n";
        | None -> ()
        end;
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
        | VarDecl(t,name,_) when not (List.mem_assoc name env) ->
            (n+1,(name,(t,n))::env)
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
    | Fundef(t,name,params,body) ->
        funs := (name,t)::!funs;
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
    | Fundecl(t,name,params) ->
        funs := (name,t)::!funs;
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
