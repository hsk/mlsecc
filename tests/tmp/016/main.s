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
  # gen_binary_expr
  # gen_int_expr
  push 42
  # gen_int_expr
  push 2
  pop rdi
  pop rax
  imul rax, rdi
  push rax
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
  # gen_binary_expr
  # gen_int_expr
  push 42
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  imul rax, rdi
  push rax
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
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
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
  # gen_binary_expr
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  imul rdi, 1
  add rax, rdi
  push rax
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
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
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
  # gen_binary_expr
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  imul rdi, 4
  add rax, rdi
  push rax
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
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 24
  push rax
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
  # gen_binary_expr
  # gen_ref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 24
  push rax
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  imul rdi, 8
  add rax, rdi
  push rax
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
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

