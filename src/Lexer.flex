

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


%%

/* ===== COMÚN: espacios en blanco ===== */
[ \t\r\n\f]+    { /* ignorar */ }



/* ===== BLOQUE B: palabras reservadas ===== */



    /* Declaracion de variabes*/

"glob"     { return symbol(sym.GLOB, yytext()); }
"loc"     { return symbol(sym.LOC, yytext()); }

    /* Funciones */

"gift"     { return symbol(sym.GIFT, yytext()); }
"navidad"     { return symbol(sym.NAVIDAD, yytext()); }
"coal"     { return symbol(sym.COAL, yytext()); }

    /*Entrada y salida*/

"show"     { return symbol(sym.SHOW, yytext()); }
"get"     { return symbol(sym.GET, yytext()); }


    /* Concidionales */

"if"     { return symbol(sym.IF, yytext()); }
"elif"     { return symbol(sym.ELIF, yytext()); }
"else"     { return symbol(sym.ELSE, yytext()); }
"switch"     { return symbol(sym.SWITCH, yytext()); }

    /* Ciclo*/

"loop"     { return symbol(sym.LOOP, yytext()); }
"exit"     { return symbol(sym.EXIT, yytext()); }
"when"     { return symbol(sym.WHEN, yytext()); }
"end"     { return symbol(sym.END, yytext()); }

    /*Saltos*/

"return"     { return symbol(sym.RETURN, yytext()); }
"break"     { return symbol(sym.BREAK, yytext()); }

    /*Operadores con nombre */

"mod"     { return symbol(sym.MODULO, yytext()); }
"pot"     { return symbol(sym.POTENCIA, yytext()); }



/* ===== BLOQUE B: operadores y símbolos ===== */

    /* Asignacion y fin se de sentencia*/

"Ͱ"     { return symbol(sym.ASIGNACION, yytext()); }
"»"     { return symbol(sym.FIN_EXPRESION, yytext()); }
","     { return symbol(sym.COMA, yytext()); }


    /*Bloques*/

"¿"     { return symbol(sym.BLOQUE_ABRE, yytext()); }
"?"     { return symbol(sym.BLOQUE_CIERRA, yytext()); }

    /*Parentesis e indices*/

"є"     { return symbol(sym.PAREN_ABRE, yytext()); }
"э"     { return symbol(sym.PAREN_CIERRA, yytext()); }
"ʃ"     { return symbol(sym.INDICE_ABRE, yytext()); }
"ʅ"     { return symbol(sym.INDICE_CIERRA, yytext()); }



    /*Logicos*/

"λ"     { return symbol(sym.AND, yytext()); }
"θ"     { return symbol(sym.OR, yytext()); }
"Σ"     { return symbol(sym.NEGACION, yytext()); }



/* ===== BLOQUE A: identificadores ===== */


/* ===== BLOQUE A: literales ===== */


/* ===== BLOQUE A: comentarios ===== */


/* ===== ERRORES (A, Fase 2): siempre de último ===== */

