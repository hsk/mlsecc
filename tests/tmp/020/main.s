.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__0]
  push rax
  # gen_int_expr
  push 16
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__1]
  push rax
  # gen_int_expr
  push 16
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__2]
  push rax
  # gen_int_expr
  push 24
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__3]
  push rax
  # gen_int_expr
  push 128
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__4]
  push rax
  # gen_int_expr
  push 16
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__5]
  push rax
  # gen_int_expr
  push 16
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__6]
  push rax
  # gen_int_expr
  push 64
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__7]
  push rax
  # gen_int_expr
  push 16
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_return_stmt
  # gen_int_expr
  push 0
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret

.Lstr__0:
  .string "sizeof(struct Token) = %d\n"

.Lstr__1:
  .string "sizeof(struct Define) = %d\n"

.Lstr__2:
  .string "sizeof(struct Type) = %d\n"

.Lstr__3:
  .string "sizeof(struct AstNode) = %d\n"

.Lstr__4:
  .string "sizeof(struct LVar) = %d\n"

.Lstr__5:
  .string "sizeof(struct Func) = %d\n"

.Lstr__6:
  .string "sizeof(struct Parser) = %d\n"

.Lstr__7:
  .string "sizeof(struct CodeGen) = %d\n"

