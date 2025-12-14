%{
type typ = TInt | TLong | TChar | TVoid | TStruct of string | TPtr of typ | TFun of typ
let rec show_typ = function
    | TInt -> "int"
    | TLong -> "long"
    | TChar -> "char"
    | TVoid -> "void"
    | TStruct x -> "struct "^x
    | TPtr typ -> (show_typ typ)^"*"
    | TFun typ -> (show_typ typ)^"(*)"
type 't annot = {v: 't; t: typ}
let a v = {v;t=TInt}
type exprK = Int of int | Var of string | Add of expr * expr | Sub of expr * expr
          | Mul of expr * expr | Div of expr * expr | Mod of expr * expr
          | Eq of expr * expr | Ne of expr * expr | Lt of expr * expr | Le of expr * expr
          | Assign of expr * expr | Call of expr * expr list | Str of string
          | Ref of expr | Deref of expr | Sizeof of typ | Member of expr * string
          | LAnd of expr * expr | LOr of expr * expr | Not of expr
          | OffsetOf of int
and expr = exprK annot
type stmt = Return of expr option | Expr of expr
          | VarDecl of typ * string * expr option | Block of stmt list
          | If of expr * stmt * stmt option
          | For of expr option * expr option * expr option * stmt
          | Break | Continue
type toplevel = Fundef of typ * string * (typ * string) list * stmt list
              | Fundecl of typ * string * (typ * string) list
              | Define of string * expr
              | StructDef of string * (string * typ) list
              | StructDecl of string
type program = toplevel list
%}
%token <string> IDENT STRING
%token <int> INT
%token DEFINE "#define"
%token RETURN "return" SEMI ";" ADD "+" SUB "-" STAR "*" DIV "/" MOD "%" AMP "&"
%token TINT "int" LPAREN "(" RPAREN ")" LBRACE "{" RBRACE "}" EOF
%token EQ "==" NE "!=" LT "<" GT ">" LE "<=" GE ">=" ASSIGN "=" COMMA ","
%token IF "if" ELSE "else" FOR "for" BREAK "break" CONTINUE "continue" WHILE "while"
%token TCHAR "char" TLONG "long" TVOID "void" SIZEOF "sizeof" STRUCT "struct"
%token DOT "." ARROW "->" AMPAMP "&&" OROR "||" LBRACK "[" RBRACK "]" NOT "!"
%token ASSIGN_ADD "+=" ASSIGN_SUB "-=" ADDADD "++" SUBSUB "--"
%start program
%type <program> program
%%
typ                 : "int"                                     {TInt}
                    | "long"                                    {TLong}
                    | "char"                                    {TChar}
                    | "void"                                    {TVoid}
                    | "struct" IDENT                            {TStruct($2)}
                    | typ "*"                                   {TPtr($1)}
primary_expr        : IDENT                                     {a(Var($1))}
                    | INT                                       {a(Int($1))}
                    | STRING                                    {a(Str($1))}
                    | "(" expr ")"                              {$2}
arg_list            : separated_list(",", expr)                 {$1}
postfix_expr        : primary_expr                              {$1}
                    | postfix_expr "(" arg_list ")"             {a(Call($1,$3))}
                    | postfix_expr "." IDENT                    {a(Member(a(Ref($1)),$3))}
                    | postfix_expr "->" IDENT                   {a(Member($1,$3))}
                    | postfix_expr "[" expr "]"                 {a(Deref(a(Add($1,$3))))}
unary_expr          : postfix_expr                              {$1}
                    | "-" unary_expr                            {a(Sub(a(Int 0),$2))}
                    | "!" unary_expr                            {a(Not($2))}
                    | "&" unary_expr                            {a(Ref($2))}
                    | "*" unary_expr                            {a(Deref($2))}
                    | "++" unary_expr                           {a(Assign($2,a(Add($2,a(Int(1))))))}
                    | "--" unary_expr                           {a(Assign($2,a(Sub($2,a(Int(1))))))}
                    | "sizeof" "(" typ ")"                      {a(Sizeof($3))}
multiplicative_expr : unary_expr                                {$1}
                    | multiplicative_expr "*" unary_expr        {a(Mul($1,$3))}
                    | multiplicative_expr "/" unary_expr        {a(Div($1,$3))}
                    | multiplicative_expr "%" unary_expr        {a(Mod($1,$3))}
additive_expr       : multiplicative_expr                       {$1}
                    | additive_expr "+" multiplicative_expr     {a(Add($1,$3))}
                    | additive_expr "-" multiplicative_expr     {a(Sub($1,$3))}
relational_expr     : additive_expr                             {$1}
                    | relational_expr "<" additive_expr         {a(Lt($1,$3))}
                    | relational_expr ">" additive_expr         {a(Lt($3,$1))}
                    | relational_expr "<=" additive_expr        {a(Le($1,$3))}
                    | relational_expr ">=" additive_expr        {a(Le($3,$1))}
equality_expr       : relational_expr                           {$1}
                    | equality_expr "==" relational_expr        {a(Eq($1,$3))}
                    | equality_expr "!=" relational_expr        {a(Ne($1,$3))}
logical_and_expr    : equality_expr                             {$1}
                    | logical_and_expr "&&" equality_expr       {a(LAnd($1,$3))}
logical_or_expr     : logical_and_expr                          {$1}
                    | logical_or_expr "||" logical_and_expr     {a(LOr($1,$3))}
assignment_expr     : logical_or_expr                           {$1}
                    | logical_or_expr "=" assignment_expr       {a(Assign($1,$3))}
                    | logical_or_expr "+=" assignment_expr      {a(Assign($1,a(Add($1,$3))))}
                    | logical_or_expr "-=" assignment_expr      {a(Assign($1,a(Sub($1,$3))))}
expr                : assignment_expr                           {$1}
return_stmt         : "return" expr? ";"                        {Return($2)}
if_stmt             : "if" "(" expr ")" stmt "else" stmt        {If($3,$5,Some $7)}
                    | "if" "(" expr ")" stmt                    {If($3,$5,None)}
for_stmt            : "for" "(" expr?";" expr?";" expr?")" stmt {For($3,$5,$7,$9)}
while_stmt          : "while" "(" expr ")" stmt                 {For(None,Some $3,None,$5)}
break_stmt          : "break" ";"                               {Break}
continue_stmt       : "continue" ";"                            {Continue}
var_decl            : typ IDENT ";"                             {VarDecl($1,$2,None)}
                    | typ IDENT "=" expr ";"                    {VarDecl($1,$2,Some $4)}
expr_stmt           : expr ";"                                  {Expr $1}
block_stmt          : "{" stmt* "}"                             {$2}
stmt                : return_stmt                               {$1}
                    | if_stmt                                   {$1}
                    | for_stmt                                  {$1}
                    | while_stmt                                {$1}
                    | break_stmt                                {$1}
                    | continue_stmt                             {$1}
                    | block_stmt                                {Block $1}
                    | var_decl                                  {$1}
                    | expr_stmt                                 {$1}
param               : typ IDENT                                 {$1,$2}
param_list          : separated_list(",", param)                {$1}
func_decl_or_def    : typ IDENT "(" param_list ")" block_stmt   {Fundef($1,$2,$4,$6)}
                    | typ IDENT "(" param_list ")" ";"          {Fundecl($1,$2,$4)}
struct_member       : typ IDENT ";"                             {$2,$1}
struct_decl_or_def  : "struct" IDENT ";"                        {StructDecl($2)}
                    | "struct" IDENT "{" struct_member* "}" ";" {StructDef($2,$4)}
define              : "#define" IDENT INT                       {Define($2,a(Int $3))}
                    | "#define" IDENT IDENT                     {Define($2,a(Var $3))}
toplebel            : func_decl_or_def                          {$1}
                    | struct_decl_or_def                        {$1}
                    | define                                    {$1}
program             : toplebel* EOF                             {$1}
