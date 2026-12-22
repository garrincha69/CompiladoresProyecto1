

import java_cup.runtime.Symbol;

%%

%class Lexer
%public
%unicode
%cup
%line
%column
%xstate COMENTARIO_ML, PANICO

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

//Reporta un error y lo añada a la lista de errores 
 private void reportarError(String tipo){
  ManejadorErrorLexico.agregarError(yytext(), tipo, yyline + 1, yycolumn + 1);
 } 
 private int lineaCom, colCom;

%}

/* ===== MACROS (definiciones regulares) ===== */
/*TO-DO: Preguntar si esta es la palabra reservada para boolenos*/
L_BOOLEAN = (true) | (false)
ID = [a-zA-Z_][a-zA-Z0-9_]*
L_ENTERO = 0|[1-9][0-9]*
L_FLOTANTE = (0|[1-9][0-9]*)\.(0|[0-9]*[1-9])
/*Para char: Unico caracter cualquiera menos comilla simple y saltos de linea*/
L_CHAR = '[^'\n\r]' 
/*Para string todos menos comillas dobles y saltos de líneas*/
L_STRING = \"[^\"\n\r]*\"
COMENTARIO_LINEA = \|.*
COMENTARIO_MULTILINEA = \¡[^!]*\!
ERROR = .+
Salto_linea = \r|\n|\r\n
%%

/* ===== COMÚN: espacios en blanco ===== */
[ \t\r\n\f]+    { /* ignorar */ }

/* ===== BLOQUE B: palabras reservadas ===== */


/* ===== BLOQUE B: operadores y símbolos ===== */


/* ===== BLOQUE A: literales ===== */
{L_ENTERO} { return symbol(sym.L_ENTERO, yytext()); }
{L_FLOTANTE} { return symbol(sym.L_FLOTANTE, yytext()); }
{L_BOOLEAN} { return symbol(sym.L_BOOLEAN, yytext()); }
{L_CHAR} { return symbol(sym.L_CHAR, yytext()); }
{L_STRING} { return symbol(sym.L_STRING, yytext()); }
{COMENTARIO_LINEA} {}
{COMENTARIO_MULTILINEA} {}

/* ===== BLOQUE A: identificadores ===== */
{ID}    { return symbol(sym.IDENTIFICADOR, yytext()); }



/* ===== ERRORES (A, Fase 2): siempre de último ===== */
/*Identificadores o numeros mal formados, Puede que numeros mal formados sean registrados con este error*/
<YYINITIAL> [0-9]+[a-zA-Z_]+ {reportarError("Identificador  o número inválido"); yybegin(PANICO);}

/*Flotante mal formado*/
<YYINITIAL> [0-9]+"." {reportarError("Flotante incompleto"); yybegin(PANICO);}

/*Char mal formado*/
<YYINITIAL> '[^'\n\r]*    { reportarError("Char mal formado"); yybegin(PANICO); }

/*String con comillas abiertas*/
<YYINITIAL> \"[^\"\n\r]*    { reportarError("String sin cerrar"); yybegin(PANICO); }

/*Comentario multilinea sin cerrar*/
<YYINITIAL> "¡"            { lineaCom = yyline + 1; colCom = yycolumn + 1;
                             yybegin(COMENTARIO_ML); }
/*Caracter invalido*/
<YYINITIAL> [^] { reportarError("Carácter no reconocido"); yybegin(PANICO); }


/*Estado  */                           
<COMENTARIO_ML> {
    "!"                    { yybegin(YYINITIAL); }
    [^!]+                  { }
    <<EOF>>                { ManejadorErrorLexico.agregarError("¡", "Comentario sin cerrar", lineaCom, colCom);
                             /*Resetear estado  */  
                             yybegin(YYINITIAL);
                             return new java_cup.runtime.Symbol(sym.EOF); }
}


/*Estado base para el comportamiento de todos los errores*/
<PANICO> {
    /*Si llego al final de la linea se reinicia el estado*/
    {Salto_linea}                { yybegin(YYINITIAL); }
    /*Si hay contenido en la linea se descarta*/
    [^\r\n]+               { }
    /*Si llego al final del archivo*/
    <<EOF>>                { yybegin(YYINITIAL);
                             return new java_cup.runtime.Symbol(sym.EOF); }
}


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

