#!/bin/bash

# Definir la raíz del proyecto
ROOT="/var/www/html"

echo "Iniciando reorganización y corrección de rutas en $ROOT..."

# --- Crear carpetas ---
mkdir -p $ROOT/css
mkdir -p $ROOT/js
mkdir -p $ROOT/img
mkdir -p $ROOT/music
mkdir -p $ROOT/data
mkdir -p $ROOT/umbrella

# --- Mover archivos ---
mv $ROOT/*.css $ROOT/css/ 2>/dev/null
mv $ROOT/*.js $ROOT/js/ 2>/dev/null
mv $ROOT/*.png $ROOT/img/ 2>/dev/null
mv $ROOT/*.jpg $ROOT/img/ 2>/dev/null
mv $ROOT/*.jpeg $ROOT/img/ 2>/dev/null
mv $ROOT/*.gif $ROOT/img/ 2>/dev/null
mv $ROOT/*.mp3 $ROOT/music/ 2>/dev/null
mv $ROOT/medicamentos.json $ROOT/data/ 2>/dev/null
mv $ROOT/carrito.html $ROOT/umbrella/ 2>/dev/null
mv $ROOT/formulario.html $ROOT/umbrella/ 2>/dev/null
mv $ROOT/productos.html $ROOT/umbrella/ 2>/dev/null

# --- Función para reemplazar rutas en HTML ---
corregir_rutas() {
    local archivo="$1"

    echo "Corrigiendo rutas en $archivo ..."

    # CSS
    sed -i 's|<link rel="stylesheet" href=".*style.css">|<link rel="stylesheet" href="'"$(dirname "$archivo")/../css/style.css"'">|' "$archivo"

    # JS
    sed -i 's|<script src=".*carrito.js"></script>|<script src="'"$(dirname "$archivo")/../js/carrito.js"'"></script>|' "$archivo"
    sed -i 's|<script src=".*productos.js"></script>|<script src="'"$(dirname "$archivo")/../js/productos.js"'"></script>|' "$archivo"

    # Imagenes (logo y productos)
    sed -i 's|src=".*logo.png"|src="'"$(dirname "$archivo")/../img/logo.png"'"|' "$archivo"
    sed -i 's|src=".*img/\(.*\)"|src="'"$(dirname "$archivo")/../img/\1"'"|' "$archivo"

    # JSON
    sed -i 's|fetch.*medicamentos.json|fetch("'"$(dirname "$archivo")/../data/medicamentos.json"'")|' "$archivo"

    # Navegación: rutas absolutas relativas al proyecto
    sed -i 's|href="index.html"|href="'"$(dirname "$archivo")/../index.html"'"|g' "$archivo"
    sed -i 's|href="productos.html"|href="'"$(dirname "$archivo")/productos.html"'"|g' "$archivo"
    sed -i 's|href="formulario.html"|href="'"$(dirname "$archivo")/formulario.html"'"|g' "$archivo"
    sed -i 's|window.location.href = '\''carrito.html'\''|window.location.href = '\''"'"$(dirname "$archivo")/carrito.html"'"'\''|' "$archivo"
}

# --- Corregir rutas en subpáginas ---
for file in $ROOT/umbrella/*.html; do
    corregir_rutas "$file"
done

# --- Corregir rutas en index.html ---
echo "Corrigiendo index.html ..."
sed -i 's|<link rel="stylesheet" href=".*style.css">|<link rel="stylesheet" href="css/style.css">|' "$ROOT/index.html"
sed -i 's|<source src=".*music/music.mp3"|<source src="music/music.mp3"|' "$ROOT/index.html"

echo "Reorganización y corrección de rutas completada."
