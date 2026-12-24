#!/usr/bin/env bash

# build.sh - Genera Lexer.java y sym.java, y compila el proyecto.

#Detener si un comando falla
set -e

#Rutas a Variables
JFLEX=lib/jflex-full-1.9.1.jar
CUP=lib/java-cup-11b-20160615.jar
CUP_RUNTIME=lib/java-cup-runtime-11b-20160615.jar

#Abrir JFlex y crear el lexer
echo "== Generando Lexer.java con JFlex =="
#nobak = no crear copias de respaldo
# -d src = Ruta a crear Lexer.java
java -jar "$JFLEX" --nobak -d src src/Lexer.flex

#Compilar CUp
echo "== Generando Parser.java y sym.java con CUP =="
#cp A:B (Classpath)-->Jars donde buscar las clases
#destdir = Archivo destino      src = Archivo de entrada
java -cp "$CUP:$CUP_RUNTIME" java_cup.Main -parser Parser -symbols sym -destdir src src/Parser.cup

#Compilar
echo "== Compilando =="
#Crear la carpeta bin si no existe (para eso -p)
mkdir -p bin
#encoding UTF8 por los simbolos del lenguaje, Los .class se deberian crear en bin y separarlos de las originales en src
javac --release 17 -encoding UTF-8 -cp "$CUP_RUNTIME" -d bin src/*.java

echo "== Listo =="

#Para ejecutar:
#Primera vez se debe dar permisos, para ello se hace: chmod +x build.sh 
#Primera vez y todas las demas se ejecuta: ./build.sh  
#Luego para correr el proyecto java -cp "bin:lib/java-cup-runtime-11b-20160615.jar" Main prueba.txt