mkdir -p ~/nexus-web && cd ~/nexus-web
cat << 'EOF' > index.html
<!DOCTYPE html>
<html lang="id">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>NexusTopUp</title>
  <style>
    * { box-sizing: border-box; margin: 0; padding: 0; font-family: system-ui, sans-serif; }
    body { min-height: 100vh; background: #0b0d12; color: #f8fafc; padding: 20px; }
    .card { max-width: 480px; margin: 0 auto; background: #141821; border: 1px solid rgba(255,255,255,0.1); border-radius: 16px; padding: 18px; }
    h1 { font-size: 1.15rem; margin-bottom: 6px; }
    p { font-size: 0.85rem; color: #9ca3af; }
  </style>
</head>
<body>
  <div class="card">
    <h1>NexusTopUp</h1>
    <p>Halaman web aktif di index.html.</p>
  </div>
</body>
</html>
EOF
termux-setup-storage
cp ~/nexus-web/index.html /sdcard/Download/index.html
