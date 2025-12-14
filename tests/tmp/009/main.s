.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_if_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_int_expr
  push 1
  # gen_int_expr
  push 1
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_int_expr
  push 2
  pop rdi
  pop rax
  cmp rax, rdi
  setne al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lelse1
  # gen_return_stmt
  # gen_int_expr
  push 12
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
  jmp .Lend1
.Lelse1:
  # gen_return_stmt
  # gen_int_expr
  push 34
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
.Lend1:
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret

