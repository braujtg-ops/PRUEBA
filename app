<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Banca Móvil - Prototipo</title>
<style>
  :root{
    --primario:#0047BA; --primario-osc:#00308A; --acento:#FFD100;
    --fondo:#F2F5FA; --texto:#1C2434; --gris:#6B7280; --ok:#16A34A; --error:#DC2626;
    --blanco:#fff; --radio:16px; --sombra:0 4px 14px rgba(0,0,0,.08);
  }
  *{box-sizing:border-box;margin:0;padding:0;font-family:"Segoe UI",Roboto,Arial,sans-serif}
  body{background:#dfe5ee;display:flex;justify-content:center;min-height:100vh}
  .app{width:100%;max-width:420px;min-height:100vh;background:var(--fondo);position:relative;overflow-x:hidden;padding-bottom:80px}
  .oculto{display:none!important}
  button{cursor:pointer;border:none;font-size:15px}
  input,select{width:100%;padding:13px;border:1px solid #CBD5E1;border-radius:10px;font-size:15px;margin-top:6px;background:#fff}
  input:focus,select:focus{outline:2px solid var(--primario);border-color:transparent}
  label{font-size:13px;color:var(--gris);display:block;margin-top:14px}
  .btn{width:100%;padding:14px;border-radius:12px;background:var(--primario);color:#fff;font-weight:600;margin-top:20px}
  .btn:hover{background:var(--primario-osc)}
  .btn-sec{background:#E2E8F0;color:var(--texto)}
  .btn-sec:hover{background:#CBD5E1}

  /* Login */
  #login{min-height:100vh;display:flex;flex-direction:column;justify-content:center;padding:30px;
    background:linear-gradient(160deg,var(--primario),var(--primario-osc))}
  .logo{color:#fff;text-align:center;margin-bottom:30px}
  .logo .icono{width:70px;height:70px;border-radius:20px;background:var(--acento);color:var(--primario);
    font-size:34px;font-weight:800;display:flex;align-items:center;justify-content:center;margin:0 auto 12px}
  .logo h1{font-size:24px}.logo p{opacity:.8;font-size:14px}
  .tarjeta-login{background:#fff;border-radius:var(--radio);padding:24px;box-shadow:var(--sombra)}
  .msg-error{color:var(--error);font-size:13px;margin-top:10px;min-height:16px}
  .ayuda{text-align:center;font-size:12px;color:var(--gris);margin-top:14px}

  /* Encabezado */
  header{background:linear-gradient(160deg,var(--primario),var(--primario-osc));color:#fff;padding:24px 20px 70px;border-radius:0 0 26px 26px}
  .top{display:flex;justify-content:space-between;align-items:center}
  .top small{opacity:.8}.top h2{font-size:20px}
  .salir{background:rgba(255,255,255,.15);color:#fff;padding:8px 12px;border-radius:10px;font-size:13px}
  .saldo-card{background:#fff;margin:-55px 20px 0;border-radius:var(--radio);padding:20px;box-shadow:var(--sombra);position:relative}
  .saldo-card small{color:var(--gris)}
  .saldo{font-size:30px;font-weight:700;margin:6px 0;display:flex;align-items:center;gap:10px}
  .ojo{background:none;font-size:20px}
  .cuenta{font-size:13px;color:var(--gris)}

  /* Acciones */
  .acciones{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;padding:20px}
  .accion{background:#fff;border-radius:14px;padding:14px 4px;text-align:center;box-shadow:var(--sombra);font-size:12px;color:var(--texto)}
  .accion span{display:block;font-size:24px;margin-bottom:6px}
  .accion:hover{transform:translateY(-2px);transition:.15s}

  .seccion{padding:0 20px}
  .seccion h3{font-size:16px;margin:10px 0 12px;display:flex;justify-content:space-between}
  .seccion h3 a{font-size:13px;color:var(--primario);cursor:pointer;font-weight:500}
  .mov{background:#fff;border-radius:12px;padding:14px;display:flex;align-items:center;gap:12px;margin-bottom:10px;box-shadow:var(--sombra)}
  .mov .ic{width:42px;height:42px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:20px;background:#EEF2FF}
  .mov .info{flex:1}.mov .info b{font-size:14px;display:block}.mov .info small{color:var(--gris);font-size:12px}
  .monto{font-weight:700;font-size:14px}.pos{color:var(--ok)}.neg{color:var(--error)}
  .vacio{text-align:center;color:var(--gris);padding:20px;font-size:14px}

  /* Pantallas internas */
  .pantalla{padding:20px}
  .barra{display:flex;align-items:center;gap:12px;margin-bottom:10px}
  .barra button{background:#fff;width:40px;height:40px;border-radius:12px;font-size:18px;box-shadow:var(--sombra)}
  .barra h2{font-size:20px}
  .caja{background:#fff;padding:20px;border-radius:var(--radio);box-shadow:var(--sombra);margin-top:10px}

  /* Tarjeta */
  .tarjeta{background:linear-gradient(135deg,#0047BA,#4F46E5);color:#fff;border-radius:18px;padding:22px;height:200px;
    display:flex;flex-direction:column;justify-content:space-between;box-shadow:var(--sombra);position:relative;overflow:hidden}
  .tarjeta.bloqueada{filter:grayscale(1);opacity:.7}
  .tarjeta::after{content:"";position:absolute;width:200px;height:200px;border-radius:50%;background:rgba(255,255,255,.1);right:-60px;top:-60px}
  .chip{width:44px;height:32px;border-radius:6px;background:var(--acento)}
  .num-tarjeta{font-size:20px;letter-spacing:3px}
  .fila{display:flex;justify-content:space-between;font-size:13px}
  .opcion{display:flex;justify-content:space-between;align-items:center;padding:14px 0;border-bottom:1px solid #EEF2F7}
  .opcion:last-child{border:none}
  .switch{width:46px;height:26px;background:#CBD5E1;border-radius:20px;position:relative;cursor:pointer;transition:.2s}
  .switch::after{content:"";position:absolute;width:20px;height:20px;background:#fff;border-radius:50%;top:3px;left:3px;transition:.2s}
  .switch.on{background:var(--ok)}.switch.on::after{left:23px}

  /* Filtros */
  .filtros{display:flex;gap:8px;margin:10px 0 14px}
  .filtro{padding:8px 14px;border-radius:20px;background:#fff;font-size:13px;box-shadow:var(--sombra)}
  .filtro.activo{background:var(--primario);color:#fff}

  /* Navegación inferior */
  nav{position:fixed;bottom:0;width:100%;max-width:420px;background:#fff;display:flex;justify-content:space-around;
    padding:10px 0;box-shadow:0 -2px 10px rgba(0,0,0,.06);z-index:10}
  nav button{background:none;font-size:11px;color:var(--gris);display:flex;flex-direction:column;align-items:center;gap:2px}
  nav button span{font-size:20px}
  nav button.activo{color:var(--primario);font-weight:600}

  /* Modal */
  .modal-fondo{position:fixed;inset:0;background:rgba(0,0,0,.45);display:flex;align-items:center;justify-content:center;z-index:50;padding:20px}
  .modal{background:#fff;border-radius:var(--radio);padding:26px;max-width:360px;width:100%;text-align:center;animation:entra .2s}
  .modal .ic-grande{font-size:50px}
  .modal h3{margin:10px 0}.modal p{color:var(--gris);font-size:14px}
  .comprobante{text-align:left;background:var(--fondo);padding:12px;border-radius:10px;margin-top:14px;font-size:13px;line-height:1.8}
  @keyframes entra{from{transform:scale(.9);opacity:0}to{transform:scale(1);opacity:1}}

  .toast{position:fixed;top:20px;left:50%;transform:translateX(-50%);background:var(--texto);color:#fff;padding:12px 20px;border-radius:10px;font-size:14px;z-index:100;animation:entra .2s}
</style>
</head>
<body>
<div class="app">

  <!-- ===== LOGIN ===== -->
  <section id="login">
    <div class="logo">
      <div class="icono">B</div>
      <h1>Banca Móvil</h1>
      <p>Prototipo de demostración</p>
    </div>
    <div class="tarjeta-login">
      <label>Usuario</label>
      <input id="usuario" placeholder="Ingresa tu usuario" autocomplete="off">
      <label>Contraseña</label>
      <input id="password" type="password" placeholder="••••">
      <div class="msg-error" id="errorLogin"></div>
      <button class="btn" onclick="iniciarSesion()">Iniciar sesión</button>
      <p class="ayuda">Demo: usuario <b>demo</b> / contraseña <b>1234</b></p>
    </div>
  </section>

  <!-- ===== INICIO ===== -->
  <section id="inicio" class="oculto vista">
    <header>
      <div class="top">
        <div><small>Bienvenido</small><h2 id="nombreUsuario">Usuario</h2></div>
        <button class="salir" onclick="cerrarSesion()">Salir ⎋</button>
      </div>
    </header>
    <div class="saldo-card">
      <small>Saldo disponible</small>
      <div class="saldo"><span id="saldo">$0.00</span><button class="ojo" onclick="toggleSaldo()" id="btnOjo">👁️</button></div>
      <div class="cuenta">Cuenta de débito •••• 4821</div>
    </div>
    <div class="acciones">
      <button class="accion" onclick="mostrar('transferir')"><span>💸</span>Transferir</button>
      <button class="accion" onclick="mostrar('pagos')"><span>🧾</span>Pagar</button>
      <button class="accion" onclick="mostrar('depositar')"><span>📥</span>Depositar</button>
      <button class="accion" onclick="mostrar('tarjeta')"><span>💳</span>Tarjeta</button>
    </div>
    <div class="seccion">
      <h3>Últimos movimientos <a onclick="mostrar('movimientos')">Ver todos</a></h3>
      <div id="listaUltimos"></div>
    </div>
  </section>

  <!-- ===== TRANSFERIR ===== -->
  <section id="transferir" class="oculto vista pantalla">
    <div class="barra"><button onclick="mostrar('inicio')">←</button><h2>Transferir</h2></div>
    <div class="caja">
      <label>Beneficiario</label>
      <select id="trContacto" onchange="llenarClabe()">
        <option value="">-- Selecciona o captura uno nuevo --</option>
      </select>
      <label>Nombre del beneficiario</label>
      <input id="trNombre" placeholder="Ej. Juan Pérez">
      <label>CLABE (18 dígitos)</label>
      <input id="trClabe" maxlength="18" inputmode="numeric" placeholder="000000000000000000">
      <label>Monto</label>
      <input id="trMonto" type="number" min="1" step="0.01" placeholder="$0.00">
      <label>Concepto</label>
      <input id="trConcepto" maxlength="40" placeholder="Ej. Renta">
      <button class="btn" onclick="transferir()">Continuar</button>
    </div>
  </section>

  <!-- ===== PAGOS ===== -->
  <section id="pagos" class="oculto vista pantalla">
    <div class="barra"><button onclick="mostrar('inicio')">←</button><h2>Pago de servicios</h2></div>
    <div class="caja">
      <label>Servicio</label>
      <select id="pgServicio">
        <option value="Luz">⚡ Luz</option>
        <option value="Agua">💧 Agua</option>
        <option value="Internet">🌐 Internet</option>
        <option value="Teléfono">📱 Telefonía</option>
        <option value="Gas">🔥 Gas</option>
      </select>
      <label>Número de referencia</label>
      <input id="pgReferencia" inputmode="numeric" placeholder="Ej. 1234567890">
      <label>Monto</label>
      <input id="pgMonto" type="number" min="1" step="0.01" placeholder="$0.00">
      <button class="btn" onclick="pagarServicio()">Pagar</button>
    </div>
  </section>

  <!-- ===== DEPOSITAR ===== -->
  <section id="depositar" class="oculto vista pantalla">
    <div class="barra"><button onclick="mostrar('inicio')">←</button><h2>Depositar (simulado)</h2></div>
    <div class="caja">
      <p style="font-size:14px;color:var(--gris)">Simula un depósito para probar la app.</p>
      <label>Monto</label>
      <input id="dpMonto" type="number" min="1" step="0.01" placeholder="$0.00">
      <button class="btn" onclick="depositar()">Depositar</button>
    </div>
  </section>

  <!-- ===== MOVIMIENTOS ===== -->
  <section id="movimientos" class="oculto vista pantalla">
    <div class="barra"><button onclick="mostrar('inicio')">←</button><h2>Movimientos</h2></div>
    <input id="buscar" placeholder="🔍 Buscar movimiento..." oninput="renderMovimientos()">
    <div class="filtros">
      <button class="filtro activo" data-f="todos" onclick="filtrar(this)">Todos</button>
      <button class="filtro" data-f="ingreso" onclick="filtrar(this)">Ingresos</button>
      <button class="filtro" data-f="egreso" onclick="filtrar(this)">Egresos</button>
    </div>
    <div id="listaTodos"></div>
  </section>

  <!-- ===== TARJETA ===== -->
  <section id="tarjeta" class="oculto vista pantalla">
    <div class="barra"><button onclick="mostrar('inicio')">←</button><h2>Mi tarjeta</h2></div>
    <div class="tarjeta" id="tarjetaVisual">
      <div class="fila"><b>DÉBITO</b><span>VISA</span></div>
      <div class="chip"></div>
      <div class="num-tarjeta" id="numTarjeta">•••• •••• •••• 4821</div>
      <div class="fila"><span id="titularTarjeta">TITULAR</span><span>12/29</span></div>
    </div>
    <div class="caja">
      <div class="opcion"><span>👁️ Mostrar número</span><div class="switch" id="swNumero" onclick="toggleNumero()"></div></div>
      <div class="opcion"><span>🔒 Bloqueo temporal</span><div class="switch" id="swBloqueo" onclick="toggleBloqueo()"></div></div>
      <div class="opcion"><span>🌐 Compras en línea</span><div class="switch on" id="swLinea" onclick="toggleSimple(this,'Compras en línea')"></div></div>
      <div class="opcion"><span>✈️ Uso en el extranjero</span><div class="switch" id="swExt" onclick="toggleSimple(this,'Uso en el extranjero')"></div></div>
    </div>
  </section>

  <!-- ===== PERFIL ===== -->
  <section id="perfil" class="oculto vista pantalla">
    <div class="barra"><h2>Mi perfil</h2></div>
    <div class="caja" style="text-align:center">
      <div style="font-size:60px">👤</div>
      <h3 id="perfilNombre">Usuario</h3>
      <p style="color:var(--gris);font-size:14px">Cliente desde 2021</p>
    </div>
    <div class="caja">
      <div class="opcion"><span>📄 Estado de cuenta</span><span>›</span></div>
      <div class="opcion"><span>🔔 Notificaciones</span><div class="switch on" onclick="toggleSimple(this,'Notificaciones')"></div></div>
      <div class="opcion"><span>❓ Ayuda</span><span>›</span></div>
    </div>
    <button class="btn btn-sec" onclick="reiniciarDatos()">Reiniciar datos de demo</button>
    <button class="btn" onclick="cerrarSesion()">Cerrar sesión</button>
  </section>

  <!-- ===== NAVEGACIÓN ===== -->
  <nav id="nav" class="oculto">
    <button data-v="inicio" class="activo" onclick="mostrar('inicio')"><span>🏠</span>Inicio</button>
    <button data-v="movimientos" onclick="mostrar('movimientos')"><span>📊</span>Movimientos</button>
    <button data-v="tarjeta" onclick="mostrar('tarjeta')"><span>💳</span>Tarjeta</button>
    <button data-v="perfil" onclick="mostrar('perfil')"><span>👤</span>Perfil</button>
  </nav>

  <div id="modal"></div>
</div>

<script>
/* ================= DATOS (simulados, guardados en localStorage) ================= */
const USUARIOS = { demo: { pass: "1234", nombre: "Ana López" } };
const CLAVE = "bancaDemo_v1";

const datosIniciales = () => ({
  saldo: 15250.75,
  bloqueada: false,
  contactos: [
    { nombre: "Juan Pérez", clabe: "012345678901234567" },
    { nombre: "María García", clabe: "072345678901234560" }
  ],
  movimientos: [
    { id: 1, tipo: "ingreso", desc: "Depósito de nómina", cat: "💼", monto: 12000, fecha: haceDias(1) },
    { id: 2, tipo: "egreso",  desc: "Supermercado",       cat: "🛒", monto: 845.30, fecha: haceDias(2) },
    { id: 3, tipo: "egreso",  desc: "Pago de luz",         cat: "⚡", monto: 420, fecha: haceDias(3) },
    { id: 4, tipo: "egreso",  desc: "Gasolina",            cat: "⛽", monto: 700, fecha: haceDias(4) },
    { id: 5, tipo: "ingreso", desc: "Transferencia recibida", cat: "💸", monto: 1500, fecha: haceDias(6) }
  ]
});

function haceDias(n){ const d = new Date(); d.setDate(d.getDate()-n); return d.toISOString(); }

let estado = JSON.parse(localStorage.getItem(CLAVE)) || datosIniciales();
let saldoVisible = true, filtroActual = "todos", usuarioActual = null;

const guardar = () => localStorage.setItem(CLAVE, JSON.stringify(estado));
const $ = id => document.getElementById(id);
const dinero = n => n.toLocaleString("es-MX", { style: "currency", currency: "MXN" });
const fechaCorta = iso => new Date(iso).toLocaleDateString("es-MX", { day: "2-digit", month: "short", hour: "2-digit", minute: "2-digit" });
const escapar = t => String(t).replace(/[&<>"']/g, c => ({ "&":"&amp;","<":"&lt;",">":"&gt;",'"':"&quot;","'":"&#39;" }[c]));

/* ================= SESIÓN ================= */
function iniciarSesion(){
  const u = $("usuario").value.trim().toLowerCase(), p = $("password").value;
  if (USUARIOS[u] && USUARIOS[u].pass === p){
    usuarioActual = USUARIOS[u];
    sessionStorage.setItem("sesion", u);
    entrar();
  } else {
    $("errorLogin").textContent = "Usuario o contraseña incorrectos";
  }
}
function entrar(){
  $("login").classList.add("oculto");
  $("nav").classList.remove("oculto");
  $("nombreUsuario").textContent = usuarioActual.nombre;
  $("perfilNombre").textContent = usuarioActual.nombre;
  $("titularTarjeta").textContent = usuarioActual.nombre.toUpperCase();
  mostrar("inicio");
}
function cerrarSesion(){
  sessionStorage.removeItem("sesion");
  document.querySelectorAll(".vista").forEach(v => v.classList.add("oculto"));
  $("nav").classList.add("oculto");
  $("login").classList.remove("oculto");
  $("password").value = ""; $("errorLogin").textContent = "";
}
$("password").addEventListener("keydown", e => { if (e.key === "Enter") iniciarSesion(); });

/* ================= NAVEGACIÓN ================= */
function mostrar(vista){
  document.querySelectorAll(".vista").forEach(v => v.classList.add("oculto"));
  $(vista).classList.remove("oculto");
  document.querySelectorAll("nav button").forEach(b => b.classList.toggle("activo", b.dataset.v === vista));
  window.scrollTo(0, 0);
  render();
}

/* ================= RENDER ================= */
function render(){
  $("saldo").textContent = saldoVisible ? dinero(estado.saldo) : "$ •••••";
  $("btnOjo").textContent = saldoVisible ? "👁️" : "🙈";
  $("listaUltimos").innerHTML = htmlMovs(estado.movimientos.slice(0, 4));
  renderMovimientos();
  // contactos
  $("trContacto").innerHTML = '<option value="">-- Selecciona o captura uno nuevo --</option>' +
    estado.contactos.map((c, i) => `<option value="${i}">${escapar(c.nombre)}</option>`).join("");
  // tarjeta
  $("tarjetaVisual").classList.toggle("bloqueada", estado.bloqueada);
  $("swBloqueo").classList.toggle("on", estado.bloqueada);
}
function htmlMovs(lista){
  if (!lista.length) return '<div class="vacio">Sin movimientos</div>';
  return lista.map(m => `
    <div class="mov">
      <div class="ic">${m.cat}</div>
      <div class="info"><b>${escapar(m.desc)}</b><small>${fechaCorta(m.fecha)}</small></div>
      <div class="monto ${m.tipo === "ingreso" ? "pos" : "neg"}">${m.tipo === "ingreso" ? "+" : "-"}${dinero(m.monto)}</div>
    </div>`).join("");
}
function renderMovimientos(){
  const q = ($("buscar").value || "").toLowerCase();
  const lista = estado.movimientos.filter(m =>
    (filtroActual === "todos" || m.tipo === filtroActual) && m.desc.toLowerCase().includes(q));
  $("listaTodos").innerHTML = htmlMovs(lista);
}
function filtrar(btn){
  document.querySelectorAll(".filtro").forEach(b => b.classList.remove("activo"));
  btn.classList.add("activo"); filtroActual = btn.dataset.f; renderMovimientos();
}
function toggleSaldo(){ saldoVisible = !saldoVisible; render(); }

/* ================= OPERACIONES ================= */
function registrar(tipo, desc, cat, monto){
  estado.movimientos.unshift({ id: Date.now(), tipo, desc, cat, monto, fecha: new Date().toISOString() });
  estado.saldo = Math.round((estado.saldo + (tipo === "ingreso" ? monto : -monto)) * 100) / 100;
  guardar();
}
function validarMonto(valor){
  const m = parseFloat(valor);
  if (isNaN(m) || m <= 0) { toast("⚠️ Ingresa un monto válido"); return null; }
  if (m > 50000) { toast("⚠️ El monto máximo por operación es $50,000"); return null; }
  return Math.round(m * 100) / 100;
}
function verificarTarjeta(){
  if (estado.bloqueada){ toast("🔒 Tu tarjeta está bloqueada temporalmente"); return false; }
  return true;
}

function llenarClabe(){
  const i = $("trContacto").value;
  if (i !== ""){ $("trNombre").value = estado.contactos[i].nombre; $("trClabe").value = estado.contactos[i].clabe; }
}
function transferir(){
  if (!verificarTarjeta()) return;
  const nombre = $("trNombre").value.trim(), clabe = $("trClabe").value.trim(),
        concepto = $("trConcepto").value.trim() || "Transferencia";
  if (!nombre) return toast("⚠️ Captura el nombre del beneficiario");
  if (!/^\d{18}$/.test(clabe)) return toast("⚠️ La CLABE debe tener 18 dígitos");
  const monto = validarMonto($("trMonto").value); if (!monto) return;
  if (monto > estado.saldo) return toast("❌ Saldo insuficiente");

  confirmar(`¿Transferir <b>${dinero(monto)}</b> a <b>${escapar(nombre)}</b>?`, () => {
    registrar("egreso", `Transf. a ${nombre}`, "💸", monto);
    if (!estado.contactos.some(c => c.clabe === clabe)) { estado.contactos.push({ nombre, clabe }); guardar(); }
    exito("Transferencia exitosa", { Beneficiario: nombre, CLABE: "••••" + clabe.slice(-4), Monto: dinero(monto), Concepto: concepto });
    ["trNombre","trClabe","trMonto","trConcepto"].forEach(id => $(id).value = "");
  });
}
function pagarServicio(){
  if (!verificarTarjeta()) return;
  const serv = $("pgServicio").value, ref = $("pgReferencia").value.trim();
  if (!/^\d{6,30}$/.test(ref)) return toast("⚠️ Referencia inválida (mínimo 6 dígitos)");
  const monto = validarMonto($("pgMonto").value); if (!monto) return;
  if (monto > estado.saldo) return toast("❌ Saldo insuficiente");
  const iconos = { Luz:"⚡", Agua:"💧", Internet:"🌐", "Teléfono":"📱", Gas:"🔥" };

  confirmar(`¿Pagar <b>${dinero(monto)}</b> de <b>${serv}</b>?`, () => {
    registrar("egreso", `Pago de ${serv}`, iconos[serv], monto);
    exito("Pago realizado", { Servicio: serv, Referencia: ref, Monto: dinero(monto) });
    $("pgReferencia").value = ""; $("pgMonto").value = "";
  });
}
function depositar(){
  const monto = validarMonto($("dpMonto").value); if (!monto) return;
  registrar("ingreso", "Depósito en efectivo", "📥", monto);
  exito("Depósito aplicado", { Monto: dinero(monto) });
  $("dpMonto").value = "";
}

/* ================= TARJETA ================= */
function toggleNumero(){
  const sw = $("swNumero"); sw.classList.toggle("on");
  $("numTarjeta").textContent = sw.classList.contains("on") ? "4152 3134 9087 4821" : "•••• •••• •••• 4821";
}
function toggleBloqueo(){
  estado.bloqueada = !estado.bloqueada; guardar(); render();
  toast(estado.bloqueada ? "🔒 Tarjeta bloqueada" : "🔓 Tarjeta desbloqueada");
}
function toggleSimple(el, nombre){
  el.classList.toggle("on");
  toast(`${nombre}: ${el.classList.contains("on") ? "activado" : "desactivado"}`);
}
function reiniciarDatos(){
  confirmar("¿Reiniciar todos los datos de la demo?", () => {
    estado = datosIniciales(); guardar(); toast("✅ Datos reiniciados"); mostrar("inicio");
  });
}

/* ================= UI: MODALES Y AVISOS ================= */
function confirmar(texto, alAceptar){
  $("modal").innerHTML = `
    <div class="modal-fondo"><div class="modal">
      <div class="ic-grande">🔐</div><h3>Confirmar operación</h3><p>${texto}</p>
      <button class="btn" id="mOk">Confirmar</button>
      <button class="btn btn-sec" onclick="cerrarModal()">Cancelar</button>
    </div></div>`;
  $("mOk").onclick = () => { cerrarModal(); alAceptar(); };
}
function exito(titulo, detalle){
  const folio = Math.floor(Math.random() * 9e8 + 1e8);
  const filas = Object.entries(detalle).map(([k, v]) => `<b>${k}:</b> ${escapar(v)}`).join("<br>");
  $("modal").innerHTML = `
    <div class="modal-fondo"><div class="modal">
      <div class="ic-grande">✅</div><h3>${titulo}</h3>
      <div class="comprobante">${filas}<br><b>Folio:</b> ${folio}<br><b>Fecha:</b> ${new Date().toLocaleString("es-MX")}</div>
      <button class="btn" onclick="cerrarModal();mostrar('inicio')">Listo</button>
    </div></div>`;
}
function cerrarModal(){ $("modal").innerHTML = ""; }
function toast(msg){
  const t = document.createElement("div"); t.className = "toast"; t.textContent = msg;
  document.body.appendChild(t); setTimeout(() => t.remove(), 2500);
}

/* ================= ARRANQUE ================= */
const s = sessionStorage.getItem("sesion");
if (s && USUARIOS[s]) { usuarioActual = USUARIOS[s]; entrar(); }
</script>
</body>
</html>
