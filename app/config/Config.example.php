<?php
/**
 * app/config/Config.example.php
 *
 * Salin file ini menjadi Config.php, lalu sesuaikan nilainya.
 *   cp app/config/Config.example.php app/config/Config.php
 */

// Base URL aplikasi — sesuaikan dengan path instalasi Anda
define('BASEURL', 'http://localhost/dimsum-cece/public');

// Aktifkan session jika belum aktif
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}
