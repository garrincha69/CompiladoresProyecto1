import java.io.*;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.HashMap;
import java_cup.runtime.Symbol;


public class Prueba {
    public static void main(String[] args) throws Exception {
        if (args.length == 0) {
            System.out.println("Uso: java PruebaB <archivo>");
            return;
        }

        // Traduce el número de cada token a su nombre (lee los campos de sym)
        HashMap<Integer, String> nombres = new HashMap<>();
        for (Field f : sym.class.getFields())
            if (f.getType() == int.class) nombres.put(f.getInt(null), f.getName());

        Reader r = new InputStreamReader(new FileInputStream(args[0]), StandardCharsets.UTF_8);
        Lexer lexer = new Lexer(r);
        Symbol t;
        while ((t = lexer.next_token()).sym != sym.EOF) {
            System.out.println(nombres.get(t.sym) + "\t'" + t.value + "'\tlínea "
                    + t.left + ", col " + t.right);
        }
    }
}