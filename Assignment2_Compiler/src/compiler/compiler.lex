package compiler;

import java_cup.runtime.*;

%%

%class Lexer
%unicode
%cup
%line
%column

%{
  private Symbol symbol(int type) {
    return new Symbol(type, yyline, yycolumn);
  }
  
  private Symbol symbol(int type, Object value) {
    return new Symbol(type, yyline, yycolumn, value);
  }
%}

/* Patterns */
Letter = [a-zA-Z]
Digit = [0-1]
Identifier = {Letter}({Letter}|{Digit})*
WhiteSpace = [ \t\r\n\f]+

%%

/* Keywords and Special Symbols - ORDER MATTERS! */
"467"           { return symbol(sym.STUDENT_CODE); }
"[b"            { return symbol(sym.BEGIN); }
"[e"            { return symbol(sym.END); }
"[c"            { return symbol(sym.CLASS_KW); }
"[i"            { return symbol(sym.IF_KW); }
"[l"            { return symbol(sym.ELSE_KW); }

/* Comparison operators - MUST come before identifiers */
"lal"           { return symbol(sym.LESS_THAN); }
"lag"           { return symbol(sym.GREATER_THAN); }
"lae"           { return symbol(sym.LESS_EQUAL); }
"lan"           { return symbol(sym.NOT_EQUAL); }

/* Keywords */
"pub"           { return symbol(sym.PUB); }
"pri"           { return symbol(sym.PRI); }
"int"           { return symbol(sym.INT); }
"str"           { return symbol(sym.STR); }

/* Operators */
"="             { return symbol(sym.ASSIGN); }
"+"             { return symbol(sym.PLUS); }
"*"             { return symbol(sym.MULTIPLY); }

/* Delimiters */
"("             { return symbol(sym.LPAREN); }
")"             { return symbol(sym.RPAREN); }
";"             { return symbol(sym.SEMICOLON); }
","             { return symbol(sym.COMMA); }

/* Identifiers and Digits - MUST come after keywords */
{Identifier}    { return symbol(sym.IDENTIFIER, yytext()); }
{Digit}         { return symbol(sym.DIGIT, yytext()); }

/* Whitespace */
{WhiteSpace}    { /* ignore */ }

/* Error */
.               { System.err.println("Illegal character: <" + yytext() + 
                  "> at line " + (yyline+1) + ", column " + (yycolumn+1)); }