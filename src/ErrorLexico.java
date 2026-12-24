public class ErrorLexico {
    String lexema, tipo;
    int lin, col;
    
    //Constructor
    ErrorLexico(String lexema, String tipo, int lin, int col){
        this.lexema = lexema;
        this.tipo = tipo;
        this.lin = lin;
        this.col = col;
    }

    //-------Metodos de clase--------
    @Override public String toString(){
        return String.format("Error de sintáxis: [%s] lexema incorrecto %s en línea %d columna %d",
                              tipo, lexema, lin, col);
    }
}
