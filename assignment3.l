%{ 
   /* Definition section */
  #include<stdio.h> 
  #include "assignment3.tab.h" 

%} 
  
/* Rule Section */

digit [0-9]
alpha [a-zA-Z]
identifier [a-zA-Z_][0-9a-zA-Z_]*
positive_int [0]|[1-9][0-9]*
number {digit}{digit}*
real {positive_int}"."{number}+[Ee]?[+-]?[1-9]*?
literalNumber {real}|{number}


%% 




("PROGRAM"|"program") { return kw_PROGRAM; }
("IMPLICIT"|"implicit") { return kw_IMPLICIT; }
("NONE"|"none") { return kw_NONE; }
("IF"|"if") { return kw_IF; }
("ELSE"|"else") { return kw_ELSE; }
("END"|"end") { return kw_END; }
("THEN"|"then") { return kw_THEN; }
("TYPE"|"type") { return kw_TYPE; }
("DO"|"do") { return kw_DO; }
("WHILE"|"while") { return kw_WHILE; }
("LEN"|"len") { return kw_LEN; }
("KIND"|"kind") { return kw_KIND; }
("CONTINUE"|"continue") { return kw_CONTINUE; }
("GOTO"|"goto") { return kw_GOTO; }
("RETURN"|"return") { return kw_RETURN; }
("SELECT"|"select") { return kw_SELECT; }
("CASE"|"case") { return kw_CASE; }
("FUNCTION"|"function") { return kw_FUNCTION; }
("RESULT"|"result") { return kw_RESULT; }
("INTENT"|"intent") { return kw_INTENT; }
("IN"|"in") { return kw_IN; }
("OUT"|"out") { return kw_OUT; }
("PRINT"|"print") { return kw_PRINT; }
("READ"|"read") { return kw_READ; }
("DIMENSION"|"dimension") { return kw_DIMENSION; }
("POINTER"|"pointer") { return kw_POINTER; }

("INTEGER"|"integer") { return dt_INT; }
("REAL"|"real") { return dt_REAL; }
("COMPLEX"|"complex") { return dt_COMPLEX; }
("LOGICAL"|"logical") { return dt_LOGICALS; }
("CHARACTER"|"character") { return dt_CHARACTER; }

((({literalNumber}*|[-]{literalNumber}*)[+](([-]{literalNumber}*|{literalNumber}*)[i]|[i]([-]{literalNumber}*|{literalNumber}*)))|[(]{literalNumber}+[,]{literalNumber}+[)]) { return ct_COMPLEX; }
({real}|[-]{real}) { return ct_REAL; }
({digit}*) { return ct_INT; }
['].*[']|["].*["] { return ct_CHARACTER; }
[.]("TRUE"|"true"|"FALSE"|"false")[.] { return ct_LOGICALS; }

({identifier}) { return IDENTIFIER; }
[:] { return sp_COLON; }
[,] { return sp_COMMA; }
[.] { return sp_STOP; }
[;] { return sp_SEMICOLON; }
[(] { return sp_LB; }
[)] { return sp_RB; }
[{] { return sp_CURLYLB; }
[}] { return sp_CURLYRB; }
[[] { return sp_SQUARELB; }
[]] { return sp_SQUARERB; }
[&] { return sp_AND; }

[=][=]|[.][Ee][Qq][.] { return op_EQUALITY; }
[/][=]|[.][Nn][Ee][.] { return op_NOTEQUALITY; }
[>]|[.][Gg][Tt][.] { return op_GREATER; }
[<]|[.][Ll][Tt][.] { return op_LESSER; }
[>][=]|[.][Gg][Ee][.] { return op_GREATEREQUAL; }
[<][=]|[.][Ll][Ee][.] { return op_LESSEREQUAL; }
[=] { return op_EQUAL; }
[+] { return op_ADD; }
[-] { return op_SUB; }
[*] { return op_MUL; }
[/] { return op_DIV; }
[%] { return op_MODULUS; }
[.][Aa][Nn][Dd][.] { return op_AND; }
[.][Oo][Rr][.] { return op_OR; }
[.][Nn][Oo][Tt][.] { return op_NOT; }
[.][Ee][Qq][Vv][.] { return op_EQV; }
[.][Nn][Ee][Qq][Vv][.] { return op_NEQV; }
[\n] { yylineno++; return nl; }
[!].* ;
[ \t]+ ;
.  ;

  
%% 
  
int yywrap() 
{ 
   
 return 1; 
} 
