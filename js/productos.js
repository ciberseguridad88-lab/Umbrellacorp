// Cargar productos desde JSON
fetch('data/medicamentos.json')
  .then(response => {
    if (!response.ok) throw new Error("No se pudo cargar medicamentos.json");
    return response.json();
  })
  .then(data => {
    const contenedor = document.getElementById('productos');
    data.forEach(med => {
      const div = document.createElement('div');
      div.className = 'producto';
      div.innerHTML = `
        <img src="../img/${med.imagen}" alt="${med.nombre}">
        <h3>${med.nombre}</h3>
        <p>${med.descripcion}</p>
        <p><strong>Precio:</strong> $${med.precio.toLocaleString()}</p>
        <button onclick='agregarAlCarrito(${JSON.stringify(med).replace(/"/g, '&quot;')})'>
          Agregar al carrito
        </button>
      `;
      contenedor.appendChild(div);
    });
  })
  .catch(err => console.error('Error cargando productos:', err));

function agregarAlCarrito(producto) {
  let carrito = JSON.parse(localStorage.getItem('carrito')) || [];
  const index = carrito.findIndex(p => p.nombre === producto.nombre);
  if (index > -1) {
    carrito[index].cantidad += 1;
  } else {
    producto.cantidad = 1;
    carrito.push(producto);
  }
  localStorage.setItem('carrito', JSON.stringify(carrito));
  actualizarIconoCarrito();
  alert(`${producto.nombre} agregado al carrito`);
}

function actualizarIconoCarrito() {
  const carrito = JSON.parse(localStorage.getItem('carrito')) || [];
  let total = carrito.reduce((acc, item) => acc + item.cantidad, 0);
  const icono = document.getElementById('cantidad-carrito');
  if (icono) icono.textContent = total;
}

document.addEventListener('DOMContentLoaded', actualizarIconoCarrito);

const iconoCarrito = document.getElementById('icono-carrito');
if (iconoCarrito) {
  iconoCarrito.addEventListener('click', () => {
    window.location.href = 'carrito.html';
  });
}
