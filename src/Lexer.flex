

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

    /* Declaración de variables */
"glob"      { return symbol(sym.GLOB, yytext()); }
"loc"       { return symbol(sym.LOC, yytext()); }

    /* Funciones */
"gift"      { return symbol(sym.GIFT, yytext()); }
"navidad"   { return symbol(sym.NAVIDAD, yytext()); }
"coal"      { return symbol(sym.COAL, yytext()); }

    /* Entrada y salida */
"show"      { return symbol(sym.SHOW, yytext()); }
"get"       { return symbol(sym.GET, yytext()); }

    /* Tipos de datos (decisión provisional, ver Parser.cup) */
"cant"      { return symbol(sym.T_ENTERO, yytext()); }
"rom"       { return symbol(sym.T_FLOTANTE, yytext()); }
"bul"       { return symbol(sym.T_BOOLEANO, yytext()); }
"chant"     { return symbol(sym.T_CHAR, yytext()); }
"cad"       { return symbol(sym.T_STRING, yytext()); }

    /* Condicionales */
"if"        { return symbol(sym.IF, yytext()); }
"elif"      { return symbol(sym.ELIF, yytext()); }
"else"      { return symbol(sym.ELSE, yytext()); }
"switch"    { return symbol(sym.SWITCH, yytext()); }

    /* Casos del switch (ver Parser.cup) */
"caso"      { return symbol(sym.CASO, yytext()); }
"casof"     { return symbol(sym.DEFECTO, yytext()); }

    /* Ciclo loop */
"loop"      { return symbol(sym.LOOP, yytext()); }
"exit"      { return symbol(sym.EXIT, yytext()); }
"when"      { return symbol(sym.WHEN, yytext()); }
"end"       { return symbol(sym.END, yytext()); }

    /* Saltos */
"return"    { return symbol(sym.RETURN, yytext()); }
"break"     { return symbol(sym.BREAK, yytext()); }

    /* Operadores con nombre */
"mod"       { return symbol(sym.MODULO, yytext()); }
"pot"       { return symbol(sym.POTENCIA, yytext()); }



/* ===== BLOQUE B: operadores y símbolos ===== */

    /* Asignación, fin de expresión y separador */
"Ͱ"         { return symbol(sym.ASIGNACION, yytext()); }
"»"         { return symbol(sym.FIN_EXPRESION, yytext()); }
","         { return symbol(sym.COMA, yytext()); }

    /* Delimitadores de bloque */
"¿"         { return symbol(sym.BLOQUE_ABRE, yytext()); }
"?"         { return symbol(sym.BLOQUE_CIERRA, yytext()); }

    /* Paréntesis e índices */
"є"         { return symbol(sym.PAREN_ABRE, yytext()); }
"э"         { return symbol(sym.PAREN_CIERRA, yytext()); }
"ʃ"         { return symbol(sym.INDICE_ABRE, yytext()); }
"ʅ"         { return symbol(sym.INDICE_CIERRA, yytext()); }

    /* Operadores lógicos */
"λ"         { return symbol(sym.AND, yytext()); }
"θ"         { return symbol(sym.OR, yytext()); }
"Σ"         { return symbol(sym.NEGACION, yytext()); }

    /* Operadores aritméticos binarios
       (como jflex toma la coincidencia más larga entoences "//" le gana a  "/") */
"+"         { return symbol(sym.SUMA, yytext()); }
"-"         { return symbol(sym.RESTA, yytext()); }
"*"         { return symbol(sym.MULTIPLICACION, yytext()); }
"/"         { return symbol(sym.DIVISION, yytext()); }
"//"        { return symbol(sym.DIVISION_ENTERA, yytext()); }

    /* Operadores unarios ("++" gana sobre "+" por coincidencia más larga) */
"++"        { return symbol(sym.INCREMENTO, yytext()); }
"--"        { return symbol(sym.DECREMENTO, yytext()); }

    /*opreadores relacionales, como se toma la coincidencia mas larga no deberia
    dar conflicto*/
"<"         { return symbol(sym.MENOR, yytext()); }
"<="        { return symbol(sym.MENOR_IGUAL, yytext()); }
">"         { return symbol(sym.MAYOR, yytext()); }
">="        { return symbol(sym.MAYOR_IGUAL, yytext()); }
"=="         { return symbol(sym.IGUAL, yytext()); }
"<>"        { return symbol(sym.DIFERENTE, yytext()); }


/* ===== BLOQUE A: identificadores ===== */


/* ===== BLOQUE A: literales ===== */


/* ===== BLOQUE A: comentarios ===== */


/* ===== ERRORES (A, Fase 2): siempre de último ===== */

