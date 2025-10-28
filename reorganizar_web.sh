#!/bin/bash

# Definir la raíz del proyecto
ROOT="/var/www/html"

echo "Iniciando reorganización de la web en $ROOT..."

# Crear carpetas necesarias
mkdir -p $ROOT/css
mkdir -p $ROOT/js
mkdir -p $ROOT/img
mkdir -p $ROOT/music
mkdir -p $ROOT/data
mkdir -p $ROOT/umbrella

# Mover CSS
if [ -f $ROOT/css/style.css ]; then
    echo "CSS ya está en su lugar."
else
    echo "Buscando archivos CSS..."
    mv $ROOT/*.css $ROOT/css/ 2>/dev/null
fi

# Mover JS
echo "Moviendo archivos JS..."
mv $ROOT/*.js $ROOT/js/ 2>/dev/null

# Mover imágenes
echo "Moviendo imágenes..."
mv $ROOT/*.png $ROOT/img/ 2>/dev/null
mv $ROOT/*.jpg $ROOT/img/ 2>/dev/null
mv $ROOT/*.jpeg $ROOT/img/ 2>/dev/null
mv $ROOT/*.gif $ROOT/img/ 2>/dev/null

# Mover música
echo "Moviendo archivos de música..."
mv $ROOT/*.mp3 $ROOT/music/ 2>/dev/null

# Mover JSON de medicamentos a data/
if [ -f $ROOT/medicamentos.json ]; then
    echo "Moviendo medicamentos.json a data/..."
    mv $ROOT/medicamentos.json $ROOT/data/
fi

# Mover subpáginas a umbrella/
echo "Moviendo subpáginas a umbrella/..."
mv $ROOT/carrito.html $ROOT/umbrella/ 2>/dev/null
mv $ROOT/formulario.html $ROOT/umbrella/ 2>/dev/null
mv $ROOT/productos.html $ROOT/umbrella/ 2>/dev/null

echo "Reorganización completa."
