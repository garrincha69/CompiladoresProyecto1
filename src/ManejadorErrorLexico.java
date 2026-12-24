import java.io.*;
import java.util.*;

public class ManejadorErrorLexico {
    private static final String ARCHIVO_ERROR = "errores.txt";
    private static final List<ErrorLexico> errores = new ArrayList<>();
    
    
    //-----Métodos de clase------
    
    //Recibe los datos de un error
    //Instancia un error lexico y lo agrega al arreglo de errores
    static void agregarError (String lexema, String tipo, int lin, int col){
        errores.add(new ErrorLexico(lexema, tipo, lin, col));
    }


    //
    static void reportarErrores(){
         //Obtener el archivo donde se reportan los errores léxicos
        try (PrintWriter pWritter = new PrintWriter(new File(ARCHIVO_ERROR), "UTF-8")){                            
            //Proceso de escritura de errores
            if (errores.isEmpty()){
                pWritter.println("No hay errores léxicos");
            }else{
                for(ErrorLexico error : errores){
                    pWritter.println(error.toString());
                }
            }
            pWritter.println("Errores léxicos " + errores.size());
                       
        } catch (FileNotFoundException | UnsupportedEncodingException e) {
        System.err.println("No se pudo escribir " + ARCHIVO_ERROR);
        e.printStackTrace();
    }
    }
    
}
