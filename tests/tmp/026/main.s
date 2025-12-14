.intel_syntax noprefix

.globl g
g:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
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

