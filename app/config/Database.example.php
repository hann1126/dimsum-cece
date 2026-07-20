<?php
/**
 * app/config/Database.example.php
 *
 * Salin file ini menjadi Database.php, lalu sesuaikan kredensial database Anda.
 *   cp app/config/Database.example.php app/config/Database.php
 */
class Database {
    private $host     = "localhost";
    private $db_name  = "dimsum_cece";   // Nama database
    private $username = "root";           // Username MySQL
    private $password = "";               // Password MySQL (kosong untuk XAMPP default)
    public  $conn;

    public function getConnection() {
        $this->conn = null;
        try {
            $this->conn = new PDO(
                "mysql:host=" . $this->host . ";dbname=" . $this->db_name,
                $this->username,
                $this->password
            );
            $this->conn->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
            $this->conn->exec("set names utf8");
        } catch (PDOException $exception) {
            echo "Koneksi Bermasalah: " . $exception->getMessage();
        }
        return $this->conn;
    }
}
