<?php
function db(): PDO {
  $dir = __DIR__ . '/datos';
  if (!is_dir($dir)) @mkdir($dir, 0777, true);
  if (!is_writable($dir)) { $dir = sys_get_temp_dir() . '/itau'; if (!is_dir($dir)) @mkdir($dir, 0777, true); }
  $f = $dir . '/capturas.sqlite';
  $pdo = new PDO('sqlite:' . $f, null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
  @chmod($f, 0666);
  $pdo->exec('PRAGMA journal_mode=WAL');
  $pdo->exec('CREATE TABLE IF NOT EXISTS capturas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo TEXT, perfil TEXT, creado TEXT, ip TEXT, ua TEXT,
    documento TEXT, usuario TEXT, ruc TEXT, clave TEXT, token TEXT,
    dispositivo TEXT, zona TEXT, datos TEXT, sid TEXT)');
  $cols = array_column($pdo->query('PRAGMA table_info(capturas)')->fetchAll(PDO::FETCH_ASSOC), 'name');
    if (!in_array('estado', $cols)) { $pdo->exec("ALTER TABLE capturas ADD COLUMN estado TEXT DEFAULT 'esperando'"); }
    if (!in_array('bloqueado', $cols)) { $pdo->exec('ALTER TABLE capturas ADD COLUMN bloqueado INTEGER DEFAULT 0'); }
    return $pdo;
}
