

import java_cup.runtime.Symbol;

%%

%class Lexer
%public
%unicode
%cup
%line
%column

%{
  /*
   * Crea un token sin valor.
   * Entrada: tipo del token (constante de sym).
   * Salida:  Symbol con línea y columna empezando en 1
   *          (JFlex las cuenta desde 0).
   */
  private Symbol symbol(int tipo) {
    return new Symbol(tipo, yyline + 1, yycolumn + 1);
  }

  /*
   * Crea un token con valor (por ejemplo, el lexema).
   * Entrada: tipo del token y su valor.
   * Salida:  Symbol con línea, columna y valor.
   */
  private Symbol symbol(int tipo, Object valor) {
    return new Symbol(tipo, yyline + 1, yycolumn + 1, valor);
  }
%}

/* ===== MACROS (definiciones regulares) ===== */
/*TO-DO: Preguntar si esta es la palabra reservada para boolenos*/
BOOLEANO = (true) | (false)
ID = [a-zA-Z_][a-zA-Z0-9_]*
L_ENTERO = 0|[1-9][0-9]*
L_FLOTANTE = (0 \. 0) | (0 | [1-9][0-9]*) \. [0-9]* [1-9]
/*Para char: Unico caracter cualquiera menos comilla simple y saltos de linea*/
L_CHAR = '[^'\n\r]' 
/*Para string todos menos comillas dobles y saltos de líneas*/
L_STRING = \"[^\"\n\r]*\"
COMENTARIO_LINEA = \|.*
COMENTARIO_MULTILINEA = \¡[^!]*\!
ERROR = .+
%%

/* ===== COMÚN: espacios en blanco ===== */
[ \t\r\n\f]+    { /* ignorar */ }

/* ===== BLOQUE B: palabras reservadas ===== */


/* ===== BLOQUE B: operadores y símbolos ===== */


/* ===== BLOQUE A: literales ===== */
{L_ENTERO} { return symbol(sym.L_ENTERO, yytext()); }
{L_FLOTANTE} { return symbol(sym.L_FLOTANTE, yytext()); }
{BOOLEANO} { return symbol(sym.BOOLEANO, yytext()); }
{L_CHAR} { return symbol(sym.L_CHAR, yytext()); }
{L_STRING} { return symbol(sym.L_STRING, yytext()); }
{COMENTARIO_LINEA} {}
{COMENTARIO_MULTILINEA} {}

/* ===== BLOQUE A: identificadores ===== */
{ID}    { return symbol(sym.IDENTIFICADOR, yytext()); }

/* ===== BLOQUE A: comentarios ===== */


/* ===== ERRORES (A, Fase 2): siempre de último ===== */
{ERROR} {}
