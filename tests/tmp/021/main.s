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
  # gen_func_call
  # gen_int_expr
  push 1
  # gen_int_expr
  push 8
  pop rsi
  pop rdi
  mov rax, 0
  call calloc
  push rax
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_assign_expr
  # gen_deref_expr
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_offsetof
  push 0
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_int_expr
  push 42
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__0]
  push rax
  # gen_deref_expr
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_offsetof
  push 0
  pop rdi
  pop rax
  add rax, rdi
  push rax
  pop rax
  push [rax]
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_assign_expr
  # gen_deref_expr
  # gen_binary_expr
  # gen_ref_expr
  # gen_deref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_offsetof
  push 4
  pop rdi
  pop rax
  add rax, rdi
  push rax
  # gen_int_expr
  push 123
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__1]
  push rax
  # gen_deref_expr
  # gen_binary_expr
  # gen_ref_expr
  # gen_deref_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_offsetof
  push 4
  pop rdi
  pop rax
  add rax, rdi
  push rax
  pop rax
  push [rax]
  pop rsi
  pop rdi
  mov rax, 0
  call printf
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

.Lstr__1:
  .string "%d\n"

