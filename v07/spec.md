```
primary-expr = ident | constant | "(" expr ")"
unary-expr = "-" unary-expr | primary-expr
multiplicative-expr = unary-expr ( ("*" | "/" | "%") unary-expr )*
additive-expr = multiplicative-expr ( ("+" | "-") multiplicative-expr )*
relational-expr = additive-expr ( ("<" | ">" | "<=" | ">=") additive-expr )*
equality-expr = relational-expr ( ("==" | "!=") relational-expr )*
assignment-expr = equality-expr ( "=" equality-expr )*
expr = assignment-expr
return-stmt = "return" expr ";"
var-decl = "int" ident ";"
expr-stmt = expr ";"
stmt = return-stmt | var-decl | expr-stmt
block-stmt = "{" stmt* "}"
func-decl-or-def = "int" ident "(" ")" block-stmt
toplevel = func-decl-or-def
program = toplevel*
```
