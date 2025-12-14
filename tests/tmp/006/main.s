.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_return_stmt
  # gen_binary_expr
  # gen_int_expr
  push 123
  # gen_int_expr
  push 123
  pop rdi
  pop rax
  cmp rax, rdi
  setl al
  movzb rax, al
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

