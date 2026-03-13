## Tutorial 3
### Fitur lanjutan yang saya pilih adalah mekanik Dash, Double Jump, dan Dash Jump.

### Proses Pengerjaan

Berikut adalah langkah-langkah logika yang diimplementasikan ke dalam script utama:

1. **Dash:**
   - Menggunakan fungsi `Time.get_ticks_msec()` untuk mencatat waktu (dalam milidetik) setiap kali pemain menekan tombol arah (`ui_left` atau `ui_right`).
   - Jika tombol arah yang sama ditekan dua kali berturut-turut dalam jeda waktu kurang dari batas yang ditentukan (`double_tap_window` = 250ms), status karakter berubah menjadi sedang melakukan dash (`is_dashing = true`).
   - Saat status `is_dashing` aktif, karakter bergerak dengan kecepatan tinggi (`dash_speed`) selama durasi yang ditentukan (`dash_timer`).
   - Gravitasi dinonaktifkan sementara (`velocity.y = 0`) agar karakter meluncur lurus secara horizontal.

2. **Double Jump:**
   - Menggunakan variabel boolean `has_double_jumped` untuk melacak apakah karakter sudah melakukan lompatan kedua saat berada di udara.
   - Saat pemain menekan tombol lompat (`ui_up`) di udara dan `has_double_jumped` masih bernilai `false`, karakter akan melompat lagi (`velocity.y = jump_speed`) dan status variabel diubah menjadi `true` untuk mencegah lompatan berkali-kali.
   - Status `has_double_jumped` akan di-reset kembali menjadi `false` setiap kali karakter menyentuh lantai (`is_on_floor()`).

3. **Dash Jump:**
   - Menambahkan pengecekan input lompat (`ui_up`) khusus saat status `is_dashing` sedang aktif.
   - Jika pemain melompat saat melakukan dash, status dash dibatalkan (`is_dashing = false`), dan status baru dinyalakan (`is_dash_jumping = true`). Karakter kemudian diberikan dorongan melompat (`jump_speed`).
   - Untuk mempertahankan kecepatan tinggi saat melayang di udara hasil dari dash jump, kecepatan horizontal karakter dievaluasi menggunakan percabangan ternary: `var active_speed = dash_speed if is_dash_jumping else walk_speed`.
   - Status `is_dash_jumping` akan dikembalikan ke `false` secara otomatis ketika karakter kembali menyentuh lantai (`is_on_floor()`).

**Referensi**
- https://forum.godotengine.org/t/double-jump-help/16175
- https://forum.godotengine.org/t/jump-while-dashing/72325/4
- https://docs.godotengine.org/en/stable/classes/class_characterbody2d.html
- https://docs.godotengine.org/en/4.4/classes/class_time.html

## Tutorial 5
### Saya mengimplementasikan interaksi Player dengan NPC

### Proses Pengerjaan

1. **Pembuatan Objek Robot dan Animasi:**

- Membuat scene baru untuk entitas NPC berwujud robot dan menambahkan node AnimatedSprite2D.

- Mengimplementasikan animasi state idle (diam) dan happy (senang) dengan mengimpor dan memotong frame dari sebuah spritesheet ke dalam properti SpriteFrames. Animasi idle diatur agar berjalan secara otomatis (autoplay).

- Menambahkan node Area2D yang dilengkapi dengan CollisionShape2D pada scene NPC untuk menciptakan zona pemicu (trigger area) interaksi di sekitar entitas robot tersebut.

2. **Pemasangan Audio NPC:**
- Menambahkan node AudioStreamPlayer2D ke dalam scene robot.

3. **Konfigurasi BGM Utama**
- Menambahkan node AudioStreamPlayer2D ke dalam scene utama dan mendaftarkannya ke group main_bgm.

4. **Scripting:**
- Menghubungkan sinyal bawaan body_entered dan body_exited dari Area2D ke dalam script NPC untuk mendeteksi masuk dan keluarnya entitas lain.

- Di dalam fungsi penerima sinyal, ditambahkan pengecekan kondisional (if body.name == "Player").

- Jika pemain mendekat (body_entered), script memanggil fungsi play("happy") pada AnimatedSprite2D dan menghentikan BGM level menggunakan get_tree().call_group("bgm_utama", "stop"), dan memutar audio interaksi NPC.

- Sebaliknya, saat pemain menjauh (body_exited), animasi dikembalikan dengan play("idle"), audio NPC dihentikan, dan BGM level diaktifkan kembali melalui perintah get_tree().call_group("bgm_utama", "play").