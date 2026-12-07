%token <int> INT
%token <string> ID

%token LPAREN
%token RPAREN
%token LCURLY_BRACE
%token RCURLY_BRACE

%token COLON
%token EQUAL
%token PLUS
%token MINUS
%token STAR
%token SLASH

%token COLON_COLON
%token COLON_EQUAL
%token EQUAL_EQUAL

%token FN
%token IF
%token ELSE

%start <Syntax.pmodule> program

%%

program:
  | EOF           { [] }
  | decl program  { $1 :: $2 }

decl:
  | ID COLON_COLON bind_rhs            { Decl $1 None $3 }
  | ID COLON type_expr COLON bind_rhs  { Decl $1 $2 $3 }

bind_rhs:
  | expr { $1 }

expr:
  | 


