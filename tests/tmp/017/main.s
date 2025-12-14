.intel_syntax noprefix

.globl foo_bar
foo_bar:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  push rdi
  sub rsp, 256
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__0]
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_func_call
  # gen_int_expr
  push 123
  pop rdi
  mov rax, 0
  call foo_bar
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

