// ── SAVORIA APP.JS ──

// Nav scroll effect
window.addEventListener('scroll', () => {
  const nav = document.getElementById('navbar');
  nav.classList.toggle('scrolled', window.scrollY > 60);
});

// Mobile nav toggle
function toggleNav() {
  const links = document.querySelector('.nav-links');
  links.classList.toggle('open');
}

// Smooth section navigation
function openSection(id) {
  document.getElementById(id).scrollIntoView({ behavior: 'smooth' });
}

// ── MENU FILTER ──
function filterMenu(category, btn) {
  document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
  btn.classList.add('active');
  document.querySelectorAll('.menu-card').forEach(card => {
    const show = category === 'all' || card.dataset.category === category;
    card.classList.toggle('hidden', !show);
  });
}

// ── CART ──
let cart = [];

function addToCart(name, price) {
  const existing = cart.find(i => i.name === name);
  if (existing) {
    existing.qty++;
  } else {
    cart.push({ name, price, qty: 1 });
  }
  updateCartUI();
  showCartFeedback();
}

function removeFromCart(index) {
  cart.splice(index, 1);
  updateCartUI();
}

function updateCartUI() {
  const count = cart.reduce((s, i) => s + i.qty, 0);
  const total = cart.reduce((s, i) => s + i.price * i.qty, 0);
  document.getElementById('cartCount').textContent = count;
  document.getElementById('cartTotal').textContent = '₹' + total.toLocaleString('en-IN');

  const itemsEl = document.getElementById('cartItems');
  if (cart.length === 0) {
    itemsEl.innerHTML = '<p style="color:var(--text-muted);text-align:center;padding:2rem;">Your cart is empty</p>';
    return;
  }
  itemsEl.innerHTML = cart.map((item, i) => `
    <div class="cart-item">
      <div>
        <div class="cart-item-name">${item.name}</div>
        <small style="color:var(--text-muted)">₹${item.price.toLocaleString('en-IN')} × ${item.qty}</small>
      </div>
      <div style="display:flex;align-items:center;gap:0.5rem">
        <span class="cart-item-price">₹${(item.price * item.qty).toLocaleString('en-IN')}</span>
        <button class="cart-item-remove" onclick="removeFromCart(${i})">✕</button>
      </div>
    </div>
  `).join('');
}

function showCartFeedback() {
  const fab = document.querySelector('.cart-fab');
  fab.style.transform = 'scale(1.15)';
  setTimeout(() => fab.style.transform = '', 300);
}

function toggleCart() {
  const panel = document.getElementById('cartPanel');
  if (panel.classList.contains('hidden')) {
    panel.classList.remove('hidden');
    requestAnimationFrame(() => panel.classList.add('open'));
  } else {
    panel.classList.remove('open');
    setTimeout(() => panel.classList.add('hidden'), 300);
  }
}

function placeOrder() {
  if (cart.length === 0) return;
  const total = cart.reduce((s, i) => s + i.price * i.qty, 0);
  document.getElementById('modalTitle').textContent = 'Order Placed!';
  document.getElementById('modalMsg').textContent =
    `Your order of ₹${total.toLocaleString('en-IN')} has been placed. Estimated time: 25-35 mins.`;
  document.getElementById('successModal').classList.remove('hidden');
  cart = [];
  updateCartUI();
  toggleCart();
}

// ── RESERVATION ──
// Set min date to today
window.addEventListener('DOMContentLoaded', () => {
  const dateInput = document.getElementById('resDate');
  if (dateInput) {
    const today = new Date().toISOString().split('T')[0];
    dateInput.min = today;
  }
  updateCartUI();
});

function handleReservation(e) {
  e.preventDefault();
  const name = document.getElementById('resName').value;
  const date = document.getElementById('resDate').value;
  const time = document.getElementById('resTime').value;
  const guests = document.getElementById('resGuests').value;

  const formattedDate = new Date(date).toLocaleDateString('en-IN', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });
  document.getElementById('modalTitle').textContent = 'Reservation Confirmed!';
  document.getElementById('modalMsg').textContent =
    `Thank you, ${name}! Your table for ${guests} is reserved on ${formattedDate} at ${time}.`;
  document.getElementById('successModal').classList.remove('hidden');
  document.getElementById('reservationForm').reset();
}

function closeModal() {
  document.getElementById('successModal').classList.add('hidden');
}

// Close modal on backdrop click
document.addEventListener('click', (e) => {
  const modal = document.getElementById('successModal');
  if (e.target === modal) closeModal();
});
