@echo off
REM build.bat - Genera Lexer.java y sym.java, y compila el proyecto.
REM Uso: desde la raiz del proyecto, ejecutar:  build.bat

set JFLEX=lib\jflex-full-1.9.1.jar
set CUP=lib\java-cup-11b-20160615.jar
set CUP_RUNTIME=lib\java-cup-runtime-11b-20160615.jar

echo == Generando Lexer.java con JFlex ==
java -jar %JFLEX% --encoding UTF-8 --nobak -d src src\Lexer.flex || exit /b 1
echo == Generando Parser.java y sym.java con CUP ==
java -cp "%CUP%;%CUP_RUNTIME%" java_cup.Main -parser Parser -symbols sym -destdir src src\Parser.cup || exit /b 1

echo == Compilando ==
if not exist bin mkdir bin
javac --release 17 -encoding UTF-8 -cp %CUP_RUNTIME% -d bin src\*.java || exit /b 1

echo == Listo ==