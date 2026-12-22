import java.io.*; //Manejo de archivos
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets; //Caracteres UTF-8
import java_cup.runtime.Symbol; //Clase Symbol para los tokens

public class Main {
    // Entrada: ruta del archivo fuente. Salida: tokens.txt
    public static void main(String[] args) throws Exception {
        //Cargar el archivo, se usa args[0] para extraer el nombre que se pase por consola
        //Ademas se fuerza a leer bytes crudos y usar utf8 por los caracteres
        Reader input = new InputStreamReader(new FileInputStream(args[0]), StandardCharsets.UTF_8);
        
        Lexer lexer = new Lexer(input);
       
       //Obtener archivo de salida y forzar a abrirlo y escribir en el con utf 8
        try (PrintWriter out = new PrintWriter("tokens.txt", "UTF-8")) {
            Symbol s = lexer.next_token();
            //Recorrer/Procesar los simbolos obtenidos del lexema
            while (s.sym != sym.EOF) {
                //Obtener datos del token y escribirlos en archivo de salida. (\t=Tabulador)
                out.println(nombreSym(s.sym) + "\t" + s.value + "\t" + s.left + "\t" + s.right); //s.left es linea y s.right es columna
                //Continuar con el siguiente token
                s = lexer.next_token();
            }
        }
        ManejadorErrorLexico.reportarErrores();
        
    }
    
    
    //Metodo para obtener el nombre de tipo de los sym
    //Recibe el numero de tipo y retorna un string con el nombre del tipo al cual corresponde el numero de entrada
    static String nombreSym(int tipo) throws Exception {
         for (Field f : sym.class.getFields())
            if (f.getType() == int.class && f.getInt(null) == tipo) return f.getName();
         return "DESCONOCIDO";
    }
}