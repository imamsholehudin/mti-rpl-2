<?php
session_start();

// ========================
// CEK LOGIN & ANTI SESSION HIJACK
// ========================
if (!isset($_SESSION["login"]) || $_SESSION["login"] !== true || !isset($_SESSION['user_id']) || !isset($_SESSION['username'])) {
    header("Location: /ui/selamat_datang.php");
    exit;
}

// ========================
// AUTO LOGOUT SERVER-SIDE (1 MENIT)
// ========================
$max_idle = 600000; // 1 menit
if (isset($_SESSION['last_activity'])) {
    if (time() - $_SESSION['last_activity'] > $max_idle) {
        session_unset();
        session_destroy();
        header("Location: /ui/selamat_datang.php?timeout=1");
        exit;
    }
}
$_SESSION['last_activity'] = time(); // update timestamp
?>

<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard E-Lang Logistic</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #00bcd4, #3f51b5);
            margin: 0;
            padding: 0;
        }

        /* Header */
        .header {
            background-color: #fff;
            padding: 10px 30px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 1px solid #ccc;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }

        .header img {
            height: 100px;
        }

        .header-text {
            flex-grow: 1;
            text-align: center;
            line-height: 1.5;
        }

        .header-text h2 {
            margin: 0;
            font-size: 20px;
            font-weight: bold;
        }

        .header-text p {
            margin: 2px 0;
            font-size: 30px;
            font-weight: bold;
        }

        /* Footer */
        footer {
            margin-top: 50px;
            text-align: center;
            color: #ffffffff;
            font-size: 13px;
            padding: 15px 0;
        }

        footer hr {
            width: 100%;
            border: 0;
            border-top: 1px solid #ccc;
            margin-bottom: 8px;
        }
    </style>
</head>
<body>
    <!-- Header -->
    <div class="header">
        <div class="header-text">
            <p> <img src="/ui/image/elang.png" alt="Logo E-Lang"> </p>
            <h2>DASHBOARD MANAGEMENT CONTROL - UNDER CONSTRUCTION</h2>
    <!-- Waktu berjalan -->
            <div id="waktu" style=" top:15px; left:180px; font-weight:bold; font-size:16px; color:black;"></div>
        </div>
        <div style="position: fixed; top:10px; right: 15px;">
            <a href="/ui/index.php" style="color:white; background:#0275d8; padding:8px 15px; border-radius:20px; font-weight:bold;">
            Kembali ke Menu
            </a>
        </div>
        <div style="width:60px"></div> <!-- penyeimbang posisi -->
    </div>

    <!-- Footer -->
    <footer>
        <img src="/ui/image/lunla.png" alt="Logo" style="width:30px; vertical-align:middle; margin-right:2px;">
        &copy; <?php echo date("Y"); ?> full support by langlangbuana university
    </footer>

    <!-- Waktu -->
    <script>
    function updateWaktu() {
        const hari = ["Minggu","Senin","Selasa","Rabu","Kamis","Jumat","Sabtu"];
        const bulan = ["Januari","Februari","Maret","April","Mei","Juni","Juli","Agustus","September","Oktober","November","Desember"];
        let now = new Date();
        let namaHari = hari[now.getDay()];
        let tanggal = now.getDate();
        let namaBulan = bulan[now.getMonth()];
        let tahun = now.getFullYear();
        let jam = now.getHours().toString().padStart(2,'0');
        let menit = now.getMinutes().toString().padStart(2,'0');
        let detik = now.getSeconds().toString().padStart(2,'0');
        let format = `${namaHari}, ${tanggal} ${namaBulan} ${tahun} | ${jam}:${menit}:${detik}`;
        document.getElementById("waktu").innerHTML = format;
    }
    setInterval(updateWaktu, 1000);
    updateWaktu();
    </script>

    <!-- Idle logout -->
    <script>
    let idleLimit = 600000; // 1 menit
    let idleTimer;

    function resetTimer() {
        clearTimeout(idleTimer);
        idleTimer = setTimeout(autoLogout, idleLimit);
    }

    function autoLogout() {
        alert("Session berakhir karena tidak ada aktivitas.");
        window.location.href = "/ui/logout.php";
    }

    // event aktivitas user
    window.onload = resetTimer;
    document.onmousemove = resetTimer;
    document.onkeypress = resetTimer;
    document.onscroll = resetTimer;
    document.onclick = resetTimer;

    // cek flag timeout dari server
    <?php if(isset($_GET['timeout']) && $_GET['timeout']==1): ?>
        alert("Session berakhir! Silakan login ulang.");
    <?php endif; ?>
    </script>

</body>
</html>
