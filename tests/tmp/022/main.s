.intel_syntax noprefix

.globl foo
foo:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__0]
  push rax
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

.globl bar
bar:
  # gen_func_prologue
  push rbp
  mov rbp, rsp
  sub rsp, 256
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__1]
  push rax
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  # gen_return_stmt
  # gen_int_expr
  push 1
  pop rax
  # gen_func_epilogue
  mov rsp, rbp
  pop rbp
  ret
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
  # gen_if_stmt
  # gen_binary_expr
  # gen_logical_expr
  # gen_func_call
  mov rax, 0
  call foo
  push rax
  pop rax
  cmp rax, 0
  je .Lelse2
  push 1
  jmp .Lend2
.Lelse2:
  # gen_func_call
  mov rax, 0
  call bar
  push rax
.Lend2:
  pop rax
  cmp rax, 0
  je .Lelse1
  # gen_func_call
  # gen_str_expr
  lea rax, [rip + .Lstr__2]
  push rax
  pop rdi
  mov rax, 0
  call printf
  push rax
  pop rax
  jmp .Lend1
.Lelse1:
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
  .string "foo\n"

.Lstr__1:
  .string "bar\n"

.Lstr__2:
  .string "baz\n"

