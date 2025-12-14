```
primary-expr = constant | "(" expr ")"
unary-expr = "-" unary-expr | primary-expr
multiplicative-expr = unary-expr ( ("*" | "/" | "%") unary-expr )*
additive-expr = multiplicative-expr ( ("+" | "-") multiplicative-expr )*
relational-expr = additive-expr ( ("<" | ">" | "<=" | ">=") additive-expr )*
equality-expr = relational-expr ( ("==" | "!=") relational-expr )*
expr = equality-expr
return-stmt = "return" expr ";"
stmt = return-stmt
block-stmt = "{" stmt* "}"
func-decl-or-def = "int" ident "(" ")" block-stmt
toplevel = func-decl-or-def
program = toplevel*
```
