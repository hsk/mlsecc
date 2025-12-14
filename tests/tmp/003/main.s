.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_return_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_int_expr
  push 2
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  imul rax, rdi
  push rax
  # gen_binary_expr
  # gen_int_expr
  push 4
  # gen_int_expr
  push 5
  pop rdi
  pop rax
  imul rax, rdi
  push rax
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_binary_expr
  # gen_int_expr
  push 10
  # gen_int_expr
  push 2
  pop rdi
  pop rax
  cqo
  idiv rdi
  push rax
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_binary_expr
  # gen_int_expr
  push 3
  # gen_int_expr
  push 2
  pop rdi
  pop rax
  cqo
  idiv rdi
  mov rax, rdx
  push rax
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

