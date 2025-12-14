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
  push 1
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
  push 2
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 24
  push rax
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 32
  push rax
  # gen_int_expr
  push 4
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 40
  push rax
  # gen_int_expr
  push 5
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 48
  push rax
  # gen_int_expr
  push 6
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 56
  push rax
  # gen_int_expr
  push 7
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 64
  push rax
  # gen_int_expr
  push 8
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 72
  push rax
  # gen_int_expr
  push 9
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_return_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
  # gen_binary_expr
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
  # gen_lvar
  mov rax, rbp
  sub rax, 24
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 32
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 40
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 48
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 56
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 64
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 72
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_int_expr
  push 0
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

