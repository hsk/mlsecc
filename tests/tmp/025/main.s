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
  push 10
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
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  # gen_for_stmt
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
.Lbegin1:
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 10
  pop rdi
  pop rax
  cmp rax, rdi
  setl al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lend1
  # gen_assign_expr
  # gen_deref_expr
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
  imul rdi, 8
  add rax, rdi
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
.Lcontinue1:
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 1
  pop rdi
  pop rax
  add rax, rdi
  push rax
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  jmp .Lbegin1
.Lend1:
  # gen_for_stmt
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
.Lbegin2:
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 10
  pop rdi
  pop rax
  cmp rax, rdi
  setl al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lend2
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
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  pop rdi
  pop rax
  imul rdi, 8
  add rax, rdi
  push rax
  pop rax
  push [rax]
  # gen_deref_expr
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
  imul rdi, 8
  add rax, rdi
  push rax
  pop rax
  push [rax]
  pop rdx
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
.Lcontinue2:
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 16
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 1
  pop rdi
  pop rax
  add rax, rdi
  push rax
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  jmp .Lbegin2
.Lend2:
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
  .string "%d %d\n"

