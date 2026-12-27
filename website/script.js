// SairKarLo website — sample data consistent with the Android app.
// Prices are estimates for planning, not live booking rates.

const hotels = [
  { name: "Hunza Serena Inn", area: "Karimabad, Hunza", price: 24500, rating: 4.8, dest: "Hunza" },
  { name: "Eagle's Nest Hotel", area: "Duikar, Hunza", price: 9800, rating: 4.6, dest: "Hunza" },
  { name: "Hunza View Hotel", area: "Karimabad, Hunza", price: 6500, rating: 4.3, dest: "Hunza" },
  { name: "Shangrila Resort", area: "Lower Kachura, Skardu", price: 22000, rating: 4.7, dest: "Skardu" },
  { name: "Skardu Serena Shigar Fort", area: "Shigar, Skardu", price: 21000, rating: 4.8, dest: "Skardu" },
  { name: "Hotel One Skardu", area: "Airport Road, Skardu", price: 7500, rating: 4.2, dest: "Skardu" },
  { name: "Hotel Pine Park", area: "Main Bazaar, Naran", price: 8900, rating: 4.4, dest: "Naran / Kaghan" },
  { name: "Rose Valley Hotel", area: "Jheel Road, Naran", price: 6200, rating: 4.1, dest: "Naran / Kaghan" },
  { name: "Arcadian Sprucewoods", area: "Shogran, Kaghan", price: 15500, rating: 4.6, dest: "Naran / Kaghan" }
];

const cars = [
  { name: "Suzuki Mehran / Alto", seats: "4 seats", price: 4500, note: "Best for short local trips" },
  { name: "Toyota Corolla", seats: "5 seats", price: 8500, note: "Comfortable for families" },
  { name: "Toyota Hiace (Grand Cabin)", seats: "14 seats", price: 16000, note: "Ideal for groups" },
  { name: "Toyota Prado 4x4", seats: "7 seats", price: 20000, note: "For Deosai, Khunjerab and rough roads" },
  { name: "Jeep (Willys / CJ)", seats: "6 seats", price: 11000, note: "For Lake Saif-ul-Malook and Siri Paye" }
];

const packing = [
  "CNIC / Passport copies", "Warm jacket and layers", "Comfortable trekking shoes",
  "Sunscreen and sunglasses", "Power bank and chargers", "Basic medicines and first aid",
  "Water bottle", "Cash in small notes (ATMs are limited)", "Rain cover / umbrella",
  "Camera or phone storage cleared", "Snacks for long drives", "Torch / headlamp"
];

const pkr = v => "PKR " + Math.round(v).toLocaleString("en-US");

function renderHotels(filter) {
  const wrap = document.getElementById("hotelCards");
  wrap.innerHTML = hotels
    .filter(h => filter === "all" || h.dest === filter)
    .map(h => `
      <article class="card listing">
        <span class="badge">${h.rating} / 5 rating</span>
        <h3>${h.name}</h3>
        <p class="meta">${h.area}</p>
        <p class="price">${pkr(h.price)} <small>/ night</small></p>
      </article>`)
    .join("");
}

function renderCars() {
  document.getElementById("carCards").innerHTML = cars.map(c => `
    <article class="card listing">
      <span class="badge">${c.seats} · driver included</span>
      <h3>${c.name}</h3>
      <p class="meta">${c.note}</p>
      <p class="price">${pkr(c.price)} <small>/ day</small></p>
    </article>`).join("");
}

document.querySelectorAll(".filter").forEach(btn => {
  btn.addEventListener("click", () => {
    document.querySelectorAll(".filter").forEach(b => b.classList.remove("active"));
    btn.classList.add("active");
    renderHotels(btn.dataset.filter);
  });
});

// Budget planner
document.getElementById("budgetForm").addEventListener("submit", e => {
  e.preventDefault();
  const dest = document.getElementById("bDest").value;
  const days = Math.max(1, parseInt(document.getElementById("bDays").value, 10) || 1);
  const people = Math.max(1, parseInt(document.getElementById("bPeople").value, 10) || 1);
  const tier = parseInt(document.getElementById("bTier").value, 10);
  const carPerDay = parseInt(document.getElementById("bCar").value, 10);

  const nights = days;
  const rooms = Math.ceil(people / 2);
  const hotel = tier * nights * rooms;
  const foodPerPersonDay = dest === "Naran / Kaghan" ? 2200 : 2500;
  const food = foodPerPersonDay * people * days;
  const transport = carPerDay * days;
  const activities = 3000 * people;
  const total = hotel + food + transport + activities;

  document.getElementById("budgetResult").innerHTML = `
    <h3>${dest} — ${days} day(s), ${people} traveller(s)</h3>
    <table>
      <tr><td>Hotel (${nights} night(s), ${rooms} room(s))</td><td>${pkr(hotel)}</td></tr>
      <tr><td>Food (${pkr(foodPerPersonDay)}/person/day)</td><td>${pkr(food)}</td></tr>
      <tr><td>Transport (${days} day(s))</td><td>${pkr(transport)}</td></tr>
      <tr><td>Activities &amp; entry fees</td><td>${pkr(activities)}</td></tr>
      <tr class="total"><td>Estimated Total</td><td>${pkr(total)}</td></tr>
      <tr><td>Per person</td><td>${pkr(total / people)}</td></tr>
    </table>
    <p class="note">Sample estimate for planning only. Actual prices vary by season and availability.</p>`;
});

// Packing checklist with localStorage persistence
const CHECK_KEY = "sairkarlo-checklist";

function loadChecked() {
  try { return JSON.parse(localStorage.getItem(CHECK_KEY)) || []; }
  catch { return []; }
}

function renderChecklist() {
  const checked = loadChecked();
  document.getElementById("checklistItems").innerHTML = packing.map((item, i) => `
    <li class="${checked.includes(i) ? "done" : ""}">
      <label>
        <input type="checkbox" data-index="${i}" ${checked.includes(i) ? "checked" : ""}>
        ${item}
      </label>
    </li>`).join("");

  document.querySelectorAll("#checklistItems input").forEach(box => {
    box.addEventListener("change", () => {
      const idx = parseInt(box.dataset.index, 10);
      let set = loadChecked();
      set = box.checked ? [...new Set([...set, idx])] : set.filter(x => x !== idx);
      localStorage.setItem(CHECK_KEY, JSON.stringify(set));
      renderChecklist();
    });
  });
}

document.getElementById("resetChecklist").addEventListener("click", () => {
  localStorage.removeItem(CHECK_KEY);
  renderChecklist();
});

renderHotels("all");
renderCars();
renderChecklist();
