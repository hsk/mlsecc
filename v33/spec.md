```
primary-expr = ident | constant | string | "(" expr ")"
arg-list = empty | expr ( "," expr )*
postfix-expr = primary-expr
           ( "[" expr "]" | "(" arg-list ")" | "." ident | "->" ident )*
type = ( "int" | "long" | "char" | "void" | "struct" ident ) ( "*" )*
unary-expr = ("-" | "!" | "&" | "*" | "++" | "--") unary-expr
           | "sizeof" "(" type ")" | postfix-expr
multiplicative-expr = unary-expr ( ("*" | "/" | "%") unary-expr )*
additive-expr = multiplicative-expr ( ("+" | "-") multiplicative-expr )*
relational-expr = additive-expr ( ("<" | ">" | "<=" | ">=") additive-expr )*
equality-expr = relational-expr ( ("==" | "!=") relational-expr )*
logical-and-expr = equality-expr ( "&&" equality-expr )*
logical-or-expr = logical-and-expr ( "||" logical-and-expr )*
assignment-expr = logical-or-expr ( ("=" | "+=" | "-=") logical-or-expr )*
expr = assignment-expr
return-stmt = "return" expr? ";"
if-stmt = "if" "(" expr ")" stmt ( "else" stmt )?
for-stmt = "for" "(" expr? ";" expr? ";" expr? ")" stmt
while-stmt = "while" "(" expr ")" stmt
break-stmt = "break" ";"
continue-stmt = "continue" ";"
var-decl = type ident ( "=" expr )? ";"
expr-stmt = expr ";"
block-stmt = "{" stmt* "}"
stmt = return-stmt | if-stmt | for-stmt | while-stmt | break-stmt
     | continue-stmt | block-stmt | var-decl | expr-stmt
param = type ident
param-list = empty | param ( "," param)*
func-decl-or-def = "int" ident "(" param-list ")" ( ";" | block-stmt )
struct-member = type ident ";"
struct-members = struct-member*
struct-decl-or-def = "struct" ident ( "{" struct-members "}" )? ";"
toplevel = struct-decl-or-def | func-decl-or-def
program = toplevel*
```
