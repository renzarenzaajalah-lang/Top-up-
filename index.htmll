<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>NexusTopUp</title>
  <style>
    :root {
      --bg: #0b0d12;
      --card: #141821;
      --card-2: #1c2230;
      --text: #f8fafc;
      --muted: #9ca3af;
      --brand: #e15b38;
      --accent: #38bdf8;
      --border: rgba(255, 255, 255, 0.1);
    }

    * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, -apple-system, sans-serif; }
    body { min-height: 100vh; background: var(--bg); color: var(--text); padding: 16px 14px 48px; }
    .wrap { max-width: 540px; margin: 0 auto; }
    .card { background: var(--card); border: 1px solid var(--border); border-radius: 16px; padding: 16px; margin-bottom: 12px; }
    h1 { font-size: 1.1rem; margin-bottom: 4px; }
    .sub { font-size: 0.78rem; color: var(--muted); margin-bottom: 12px; }
    .grid-2 { display: grid; grid-template-columns: repeat(2, 1fr); gap: 8px; }
    .opt { background: var(--card-2); border: 1px solid var(--border); border-radius: 11px; padding: 10px; text-align: left; color: var(--text); cursor: pointer; }
    .opt.active { border-color: var(--brand); background: rgba(225, 91, 56, 0.16); }
    .opt strong { display: block; font-size: 0.84rem; }
    .opt span { display: block; font-size: 0.74rem; color: #fdba74; font-weight: 700; margin-top: 2px; }
    label { display: block; font-size: 0.78rem; color: #cbd5e1; margin: 12px 0 5px; font-weight: 600; }
    input { width: 100%; padding: 10px 12px; border-radius: 11px; border: 1px solid var(--border); background: var(--bg); color: var(--text); font-size: 0.88rem; outline: none; }
    .btn { width: 100%; margin-top: 12px; padding: 11px; border: none; border-radius: 11px; background: var(--brand); color: #fff; font-weight: 800; font-size: 0.9rem; cursor: pointer; }
    .out { margin-top: 10px; padding: 10px 12px; border-radius: 11px; background: var(--bg); border: 1px solid var(--border); font-size: 0.8rem; color: var(--accent); min-height: 38px; }
  </style>
</head>
<body>
  <div class="wrap">
    <div class="card">
      <h1>NexusTopUp</h1>
      <p class="sub">Pilih paket lalu masukkan ID atau nomor tujuan.</p>

      <div class="grid-2" id="pkgList">
        <button type="button" class="opt active" data-name="70 Diamonds FF" data-price="10000" onclick="pickPkg(this)">
          <strong>70 Diamonds FF</strong>
          <span>Rp 10.000</span>
        </button>
        <button type="button" class="opt" data-name="140 Diamonds FF" data-price="20000" onclick="pickPkg(this)">
          <strong>140 Diamonds FF</strong>
          <span>Rp 20.000</span>
        </button>
        <button type="button" class="opt" data-name="86 Diamonds ML" data-price="22000" onclick="pickPkg(this)">
          <strong>86 Diamonds ML</strong>
          <span>Rp 22.000</span>
        </button>
        <button type="button" class="opt" data-name="Pulsa 20.000" data-price="21000" onclick="pickPkg(this)">
          <strong>Pulsa 20.000</strong>
          <span>Rp 21.000</span>
        </button>
      </div>

      <label for="target">ID / Nomor Tujuan</label>
      <input type="text" id="target" placeholder="Contoh: 12345678 atau 081234567890" />

      <button type="button" class="btn" onclick="runOrder()">Jalankan</button>
      <div class="out" id="out">Siap digunakan.</div>
    </div>
  </div>

  <script>
    let activePkg = { name: "70 Diamonds FF", price: 10000 };
    const rp = (n) => "Rp " + Number(n || 0).toLocaleString("id-ID");

    function pickPkg(btn) {
      document.querySelectorAll("#pkgList .opt").forEach((el) => el.classList.remove("active"));
      btn.classList.add("active");
      activePkg = { name: btn.dataset.name, price: Number(btn.dataset.price) };
      document.getElementById("out").textContent = `Dipilih: ${activePkg.name} (${rp(activePkg.price)})`;
    }

    function runOrder() {
      const target = document.getElementById("target").value.trim();
      const out = document.getElementById("out");
      if (!target) {
        out.textContent = "Masukkan ID atau nomor tujuan dulu.";
        return;
      }
      out.textContent = `Pesanan: ${activePkg.name} → ${target} | Total: ${rp(activePkg.price)}`;
    }
  </script>
</body>
</html>
