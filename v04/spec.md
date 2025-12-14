```
primary-expr = constant | "(" expr ")"
multiplicative-expr = primary-expr ( ("*" | "/" | "%") primary-expr )*
additive-expr = multiplicative-expr ( ("+" | "-") multiplicative-expr )*
expr = addive-expr
return-stmt = "return" expr ";"
stmt = return-stmt
block-stmt = "{" stmt* "}"
func-decl-or-def = "int" ident "(" ")" block-stmt
toplevel = func-decl-or-def
program = toplevel*
```
