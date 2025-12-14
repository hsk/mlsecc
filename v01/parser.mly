%{
type 't annot = {v: 't}
let a v = {v}
type exprK = Int of int
and expr = exprK annot
type stmt = Return of expr
type toplevel = Fundef of string * stmt list
type program = toplevel list
%}
%token <string> IDENT
%token <int> INT
%token RETURN "return" SEMI ";"
%token TINT "int" LPAREN "(" RPAREN ")" LBRACE "{" RBRACE "}" EOF
%start program
%type <program> program
%%
primary_expr    : INT                           {a(Int($1))}
expr            : primary_expr                  {$1}
return_stmt     : "return" expr ";"             {Return($2)}
stmt            : return_stmt                   {$1}
block_stmt      : "{" stmt* "}"                 {$2}
func_decl_or_def: "int" IDENT "(" ")" block_stmt{Fundef($2,$5)}
toplebel        : func_decl_or_def              {$1}
program         : toplebel* EOF                 {$1}
