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
  # gen_unary_expr
  # gen_int_expr
  push 1
  pop rax
  mov rdi, 0
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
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
  # gen_unary_expr
  # gen_int_expr
  push 0
  pop rax
  mov rdi, 0
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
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
  # gen_unary_expr
  # gen_int_expr
  push 23
  pop rax
  mov rdi, 0
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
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
  .string "%d\n"

.Lstr__1:
  .string "%d\n"

.Lstr__2:
  .string "%d\n"

