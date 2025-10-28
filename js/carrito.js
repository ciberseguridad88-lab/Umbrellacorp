// Cargar carrito desde localStorage
let carrito = JSON.parse(localStorage.getItem('carrito')) || [];

function mostrarCarrito() {
    const tbody = document.querySelector('#tabla-carrito tbody');
    tbody.innerHTML = '';
    let total = 0;
    carrito.forEach((item, index) => {
        const subtotal = item.precio * item.cantidad;
        total += subtotal;
        tbody.innerHTML += `
            <tr>
                <td>${item.nombre}</td>
                <td>${item.cantidad}</td>
                <td>$${item.precio.toFixed(2)}</td>
                <td>$${subtotal.toFixed(2)}</td>
                <td><button onclick="eliminarProducto(${index})">Eliminar</button></td>
            </tr>
        `;
    });
    document.getElementById('total').textContent = total.toFixed(2);
}

function eliminarProducto(index) {
    carrito.splice(index, 1);
    localStorage.setItem('carrito', JSON.stringify(carrito));
    mostrarCarrito();
    actualizarIconoCarrito();
}

function vaciarCarrito() {
    carrito = [];
    localStorage.setItem('carrito', JSON.stringify(carrito));
    mostrarCarrito();
    actualizarIconoCarrito();
}

// Actualizar icono del carrito en todas las páginas
function actualizarIconoCarrito() {
    const carritoLocal = JSON.parse(localStorage.getItem('carrito')) || [];
    const total = carritoLocal.reduce((sum, item) => sum + item.cantidad, 0);
    const icono = document.getElementById('cantidad-carrito');
    if(icono) icono.textContent = total;
}

document.addEventListener('DOMContentLoaded', () => {
    mostrarCarrito();
    actualizarIconoCarrito();
});
