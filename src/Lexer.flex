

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

ID = [a-zA-Z_][a-zA-Z0-9_]*
%%

/* ===== COMÚN: espacios en blanco ===== */
[ \t\r\n\f]+    { /* ignorar */ }

/* ===== BLOQUE B: palabras reservadas ===== */


/* ===== BLOQUE B: operadores y símbolos ===== */


/* ===== BLOQUE A: identificadores ===== */
{ID}    { return symbol(sym.IDENTIFICADOR, yytext()); }

/* ===== BLOQUE A: literales ===== */


/* ===== BLOQUE A: comentarios ===== */


/* ===== ERRORES (A, Fase 2): siempre de último ===== */

