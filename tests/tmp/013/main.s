.intel_syntax noprefix

.globl fib
fib:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  push rdi
  sub rsp, 256
  # gen_if_stmt
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 1
  pop rdi
  pop rax
  cmp rax, rdi
  setle al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lelse1
  # gen_return_stmt
  # gen_int_expr
  push 1
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
  jmp .Lend1
.Lelse1:
  # gen_return_stmt
  # gen_binary_expr
  # gen_func_call
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 1
  pop rdi
  pop rax
  sub rax, rdi
  push rax
  pop rdi
  mov rax, 0
  call fib
  push rax
  # gen_func_call
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 2
  pop rdi
  pop rax
  sub rax, rdi
  push rax
  pop rdi
  mov rax, 0
  call fib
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
.Lend1:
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
  # gen_func_call
  # gen_int_expr
  push 10
  pop rdi
  mov rax, 0
  call fib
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

