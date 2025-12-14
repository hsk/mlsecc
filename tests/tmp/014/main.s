.intel_syntax noprefix

.globl main
main:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_for_stmt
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
.Lbegin1:
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 100
  pop rdi
  pop rax
  cmp rax, rdi
  setle al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lend1
  # gen_if_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 15
  pop rdi
  pop rax
  cqo
  idiv rdi
  mov rax, rdx
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lelse2
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__0]
  push rax
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  jmp .Lend2
.Lelse2:
  # gen_if_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 3
  pop rdi
  pop rax
  cqo
  idiv rdi
  mov rax, rdx
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lelse3
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__1]
  push rax
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  jmp .Lend3
.Lelse3:
  # gen_if_stmt
  # gen_binary_expr
  # gen_binary_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  # gen_int_expr
  push 5
  pop rdi
  pop rax
  cqo
  idiv rdi
  mov rax, rdx
  push rax
  # gen_int_expr
  push 0
  pop rdi
  pop rax
  cmp rax, rdi
  sete al
  movzb rax, al
  push rax
  pop rax
  cmp rax, 0
  je .Lelse4
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__2]
  push rax
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  jmp .Lend4
.Lelse4:
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__3]
  push rax
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
  pop rax
  push [rax]
  pop rsi
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
.Lend4:
.Lend3:
.Lend2:
.Lcontinue1:
  # gen_assign_expr
  # gen_lvar
  mov rax, rbp
  sub rax, 8
  push rax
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
  add rax, rdi
  push rax
  pop rdi
  pop rax
  mov [rax], rdi
  push rdi
  pop rax
  jmp .Lbegin1
.Lend1:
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
  .string "FizzBuzz\n"

.Lstr__1:
  .string "Fizz\n"

.Lstr__2:
  .string "Buzz\n"

.Lstr__3:
  .string "%d\n"

