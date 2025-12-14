```
primary-expr = constant
additive-expr = primary-expr ( ("+" | "-") primary-expr )*
expr = addive-expr
return-stmt = "return" expr ";"
stmt = return-stmt
block-stmt = "{" stmt* "}"
func-decl-or-def = "int" ident "(" ")" block-stmt
toplevel = func-decl-or-def
program = toplevel*
```
