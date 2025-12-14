.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  # gen_int_expr
  push 42
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_int_expr
  push 28
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_return_stmt
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret

