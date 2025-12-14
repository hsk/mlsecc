```
primary-expr     = int
expr             = primary-expr
return-stmt      = "return" expr ";"
stmt             = return-stmt
block-stmt       = "{" stmt* "}"
func-decl-or-def = "int" ident "(" ")" block-stmt
toplevel         = func-decl-or-def
program          = toplevel*
```
