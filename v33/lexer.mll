{
open Parser
exception Eof
}
let alpha = ['a'-'z' 'A'-'Z' '_']
let alnum = ['a'-'z' 'A'-'Z' '_' '0'-'9']
rule token = parse
  | [' ' '\t' '\n']   { token lexbuf }
  | "//" [^ '\n']+    { token lexbuf }
  | ['0'-'9']+ as i   { INT(int_of_string i) }
  | "//" [^ '\n']+    { token lexbuf }
  | '#' alpha alnum* as i
                      { match i with
                        | "#define" -> DEFINE
                        | _ -> failwith ("parse error "^i)
                      }
  | alpha alnum* as i { match i with
                        | "return" -> RETURN
                        | "int" -> TINT
                        | "char" -> TCHAR
                        | "long" -> TLONG
                        | "void" -> TVOID
                        | "struct" -> STRUCT
                        | "if" -> IF
                        | "else" -> ELSE
                        | "for" -> FOR
                        | "while" -> WHILE
                        | "break" -> BREAK
                        | "continue" -> CONTINUE
                        | "sizeof" -> SIZEOF
                        | _ -> IDENT(i) }
  | '"' ([^ '"' '\\']|'\\' _)* '"' as i
                      { STRING(i) }
  | "'\\n'"           { INT(Char.code '\n')}
  | "'\\"(_ as i)'\'' { INT(Char.code i)}
  | '\'' (_ as i)'\'' { INT(Char.code i)}
  | '+'               { ADD }
  | '-'               { SUB }
  | '*'               { STAR }
  | '/'               { DIV }
  | '%'               { MOD }
  | '&'               { AMP }
  | '='               { ASSIGN }
  | "+="              { ASSIGN_ADD }
  | "-="              { ASSIGN_SUB }
  | "++"              { ADDADD }
  | "--"              { SUBSUB }
  | "=="              { EQ }
  | "!="              { NE }
  | '<'               { LT }
  | '>'               { GT }
  | "<="              { LE }
  | ">="              { GE }
  | '('               { LPAREN }
  | ')'               { RPAREN }
  | '{'               { LBRACE }
  | '}'               { RBRACE }
  | '['               { LBRACK }
  | ']'               { RBRACK }
  | ';'               { SEMI }
  | ','               { COMMA }
  | '.'               { DOT }
  | "->"              { ARROW }
  | "&&"              { AMPAMP }
  | "||"              { OROR }
  | "!"               { NOT }
  | eof               { EOF }
