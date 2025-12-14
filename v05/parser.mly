%{
type 't annot = {v: 't}
let a v = {v}
type exprK = Int of int | Add of expr * expr | Sub of expr * expr
          | Mul of expr * expr | Div of expr * expr | Mod of expr * expr
and expr = exprK annot
type stmt = Return of expr
type toplevel = Fundef of string * stmt list
type program = toplevel list
%}
%token <string> IDENT
%token <int> INT
%token RETURN "return" SEMI ";" ADD "+" SUB "-" STAR "*" DIV "/" MOD "%"
%token TINT "int" LPAREN "(" RPAREN ")" LBRACE "{" RBRACE "}" EOF
%start program
%type <program> program
%%
primary_expr        : INT                                   {a(Int($1))}
                    | "(" expr ")"                          {$2}
unary_expr          : primary_expr                          {$1}
                    | "-" unary_expr                        {a(Sub(a(Int 0),$2))}
multiplicative_expr : unary_expr                            {$1}
                    | multiplicative_expr "*" unary_expr    {a(Mul($1,$3))}
                    | multiplicative_expr "/" unary_expr    {a(Div($1,$3))}
                    | multiplicative_expr "%" unary_expr    {a(Mod($1,$3))}
additive_expr       : multiplicative_expr                   {$1}
                    | additive_expr "+" multiplicative_expr {a(Add($1,$3))}
                    | additive_expr "-" multiplicative_expr {a(Sub($1,$3))}
expr                : additive_expr                         {$1}
return_stmt         : "return" expr ";"                     {Return($2)}
stmt                : return_stmt                           {$1}
block_stmt          : "{" stmt* "}"                         {$2}
func_decl_or_def    : "int" IDENT "(" ")" block_stmt        {Fundef($2,$5)}
toplebel            : func_decl_or_def                      {$1}
program             : toplebel* EOF                         {$1}
