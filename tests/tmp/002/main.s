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
  # gen_int_expr
  push 5
  # gen_int_expr
  push 20
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_int_expr
  push 4
  pop rdi
  pop rax
  sub rax, rdi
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

