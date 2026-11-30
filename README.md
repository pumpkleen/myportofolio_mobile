[![Build Status](https://github.com/USERNAME_GITHUB/myportofolio_mobile/actions/workflows/main.yaml/badge.svg)](https://github.com/USERNAME_GITHUB/myportofolio_mobile/actions/workflows/main.yaml)

Nama: Cheryl Mahira Indarto
Npm: 2506606093
Kelas: PBP A

### Tugas 7

**1. Konsep Widget Tree dan Hubungan Parent-Child**

Widget Tree pada Flutter adalah struktur hierarkis dari seluruh widget yang saling tersusun untuk membangun antarmuka pengguna (UI). Konsep hubungan parent-child bekerja dengan cara widget induk (seperti Column, Row, atau Container) membungkus dan mengontrol tata letak serta batasan ukuran (constraints) dari widget anak (seperti Text atau Icon) yang ada di dalamnya. Perubahan pada induk akan mengalir ke anak-anaknya, membentuk kerangka aplikasi yang saling terhubung dari root hingga ke elemen paling kecil di layar.


**2. Widget yang Digunakan dalam Proyek dan Fungsinya**

**MaterialApp:** Widget utama pengatur konfigurasi global aplikasi seperti judul dan tema warna.
**Scaffold:** Menyediakan kerangka visual dasar halaman aplikasi, menampung elemen struktural seperti app bar dan body.
**AppBar:** Menampilkan bilah navigasi di bagian atas layar sebagai tempat judul halaman ("MyPortfolio").
**Padding:** Memberikan ruang kosong (jarak dalam) di sekeliling widget anaknya agar tidak menempel ke tepi layar.
**Column:** Mengatur tata letak widget anak-anaknya secara garis lurus vertikal (dari atas ke bawah).
**Row:** Mengatur tata letak widget anak-anaknya secara garis lurus horizontal (bersebelahan dari kiri ke kanan).
**Center:** Memosisikan widget anaknya tepat di tengah ruang yang tersedia.
**SizedBox:** Memberikan jarak kosong vertikal atau horizontal dengan ukuran pasti (misalnya height: 16.0).
**GridView:** Menampilkan daftar widget (ItemCard) dalam tata letak kisi (grid) dengan jumlah kolom tertentu.
**Card:** Membuat kotak dengan efek bayangan (elevasi) bergaya Material Design untuk membungkus InfoCard.
**Container:** Kotak kosong serbaguna yang bisa dikustomisasi ukurannya, digunakan di dalam InfoCard untuk mengatur lebar kartu.
**Text:** Menampilkan rentetan tulisan dengan gaya (style) tertentu di layar, seperti NPM dan nama.
**Material:** Memberikan efek visual seperti warna latar dan lengkungan sudut (borderRadius) pada kartu menu.
**InkWell:** Memberikan area sentuh reaktif yang merespons klik (onTap) dengan efek riak air (ripple).
**Icon:** Menampilkan gambar ikon vektor standar (seperti Icons.folder atau Icons.logout).
**ScaffoldMessenger & SnackBar:** Digunakan bersamaan untuk memunculkan pesan pop-up singkat di bagian bawah layar saat tombol ditekan.

**3. Fungsi MaterialApp sebagai Root Widget**
MaterialApp berfungsi untuk mengatur konfigurasi tingkat tertinggi yang dibutuhkan untuk membangun aplikasi bergaya Material Design. Widget ini umumnya digunakan sebagai root widget karena ia menyediakan ThemeData, navigasi antarlayar routes, pelokalan bahasa, dan pengaturan global lainnya yang akan diwarisi oleh seluruh halaman dan widget di bawahnya.

**4. Perbedaan StatelessWidget dan StatefulWidget**

StatelessWidget: Bersifat statis (immutable). Tampilannya dikunci dan tidak akan berubah setelah pertama kali digambar di layar. Dalam proyek ini, MyApp, MyHomePage, InfoCard, dan ItemCard adalah StatelessWidget karena datanya (seperti NPM, nama, dan daftar tombol) sudah ditetapkan di awal dan tidak berubah saat aplikasi berjalan.
StatefulWidget: Bersifat dinamis (mutable). Memiliki objek State yang memungkinkan widget menggambar ulang dirinya sendiri ketika ada pembaruan data (menggunakan fungsi setState()).Kapan memilihnya: StatelessWidget digunakan untuk elemen UI yang datanya tetap (seperti layar beranda yang informatif).

StatefulWidget digunakan untuk elemen yang harus merespons perubahan secara langsung, seperti formulir input, checkbox, atau angka counter yang terus bertambah.

**5. Konsep BuildContext dan Penggunaannya**
BuildContext adalah objek yang menyimpan informasi tentang posisi pasti dari sebuah widget di dalam Widget Tree. Objek ini berfungsi sebagai penghubung antara widget tersebut dengan widget lain di sekitarnya. Di dalam metode build(BuildContext context), context digunakan untuk mengambil data global dari widget induk. Sebagai contoh, context digunakan untuk mengambil tema warna (Theme.of(context)), mengukur proporsi lebar layar perangkat (MediaQuery.of(context)), dan memanggil SnackBar (ScaffoldMessenger.of(context)).

**6. Hot Reload vs Hot Restart**

Hot Reload: Memuat ulang perubahan kode UI (tampilan) ke dalam sistem tanpa menghancurkan state (data) aplikasi yang sedang berjalan. Eksekusinya sangat cepat dan ideal untuk mengecek perubahan warna, teks, atau tata letak.

Hot Restart: Menghentikan aplikasi, menghapus semua memori state (mengembalikan variabel data ke nilai awal), lalu memuat ulang seluruh kode. Waktu tunggunya sedikit lebih lama dari hot reload.

Hot Restart atau Full Restart wajib dilakukan jika terdapat perubahan pada logika inisialisasi awal, perubahan variabel global, penambahan aset baru (gambar/font), atau modifikasi konfigurasi native sistem (seperti merombak pubspec.yaml, AndroidManifest.xml, atau file build lainnya).

## Deklarasi Penggunaan AI (AI Disclosure)

Dalam proses pengerjaan tugas 7 ini, pada bagian implementasi kode saya mengikuti seluruh arahan dari tutorial 8 tanpa menggunakan AI. Penggunaan AI digunakan dalam membantu saya memahami materi dan konsep dasar arsitektur flutter, seperti cara kerja Widget Tree, perbedaan dan penerapan StatelessWidget serta StatefulWidget, hingga peran esensial BuildContext.

Seluruh penjelasan dan analisis konseptual yang disarankan oleh AI telah ditinjau ulang, dipahami, dan disesuaikan secara mandiri agar sepenuhnya selaras dengan struktur proyek awal serta memenuhi seluruh metrik penilaian tugas.

https://share.gemini.google/xS1EZgYyxAxo


### Tugas 8

1. Jelaskan perbedaan antara Navigator.push(), Navigator.pushReplacement(), dan Navigator.pop(). Metode apa yang digunakan untuk membuka formulir dari kartu aksi? Jelaskan juga bagaimana opsi Home di drawer membawa pengguna kembali ke halaman utama.
- Navigator.push() akan menambahkan suatu route ke dalam stack route yang dikelola oleh Navigator. Method ini menyebabkan route yang ditambahkan berada pada paling atas stack, sehingga route yang baru saja ditambahkan tersebut akan muncul dan ditampilkan kepada pengguna.
- Navigator.pushReplacement() akan mereplace page yang sekarang. Jadi, bakal dihapus dari stack, kemudian menambahkan page baru ke stack. Kalo kayak gini, jadinya gabisa ngepop dari stack, alias gabisa undo.
- Navigator.pop() menghapus route yang sedang ditampilkan kepada pengguna (atau dalam kata lain, route yang berada pada paling atas stack) dari stack route yang dikelola oleh Navigator. Method ini menyebabkan aplikasi untuk berpindah dari route yang sedang ditampilkan kepada pengguna ke route yang berada di bawahnya pada stack yang dikelola Navigator.

2. Bagaimana susunan Scaffold, AppBar, dan Drawer membantu menjaga struktur halaman tetap konsisten? Berikan satu contoh penggunaan warna tema portofolio di lebih dari satu halaman.
- scaffold adalah kerangka dasar yang menjadi struktur dasar tata letak satu halaman penuh. Scaffold menyediakan tempat yang sudah diatur posisinya untuk berbagai komponen, supaya satu halaman jadi rapi. Appbar adalah bagian di atas app, biasanya berisi tombol untuk membuka drawer dan juga ada indikator posisi user sekarang ada di page mana. Drawer adalah navigation bar yang terletak di samping, dia letaknya tersembunyi pada kondisi awal dan dapat dibuka melalui tombol yang ada di appbar. Salah satu contoh penggunaan warna tema portofolio di lebih dari satu halaman adalah penggunaan warna MyHomePage.ungu secara konsisten pada appbar di setiap halaman (menu, project_form, dan experience_form).

3. Mengapa tata letak tersebut dipilih untuk formulir? Jelaskan peran widget pengatur jarak dan widget penggulir ketika ruang layar terbatas.
- tata letak formulir disusun secara berurutan dari atas ke bawah, tata letak tersebut dipilih agar pengguna tidak merasa bingung saat mengisi form. Form dimulai dari atas, dari data-data prioritas tinggi seperti nama dan deskripsi proyek-experience (dengan kata lain data yang tidak boleh kosong), dan dilanjut dengan data-data yang mencakup informasi tambahan seperti waktu, website, dan  teknologi yang digunakan. Hal ini dilakukan agar pengguna mengisi data-data penting terlebih dahulu. Widget pengatur jarak seperti padding berperan memberikan gap antar section, sehingga kotak input setiap pertanyaan tidak berdempetan. Widget penggulir ketika ruang layar terbatas berperan untuk membuat form dapat discroll ketika layar tidak cukup untuk memuat seluruh isi form sekaligus, sehingga ketimbang membuat form menjadi berdempetan atau malah terlihat terlalu kecil, form dibuat tetap berukuran sama namun dapat digulir ke bawah.

4. Apa peran GlobalKey<FormState>, validator, dan validate() saat tombol Simpan ditekan? Berikan satu contoh nilai yang ditolak oleh validasi dan jelaskan mengapa memilih jenis input atau papan ketik saja belum cukup.
- GlobalKey<FormState> digunakan untuk menyimpan current FormState sehingga dapat diidentifikasi dan memungkinkan kita melakukan validasi pada form tersebut.
- validator digunakan untuk memvalidasi isi TextFormField dan mengembalikan pesan error apabila input tidak memenuhi ketentuan.
- validate() adalah fungsi yang ketika dipanggil akan menjalankan validasi pada seluruh field yang memiliki validator
tiga hal tersebut berperan dalam mencegah submisi yang tidak sesuai format untuk diproses dan diterima oleh form, sehingga isi form yang tidak memenuhi ketentuan akan ditolak mengembalikan pesan yang menyatakan bagian mana yang tidak sesuai dengan ketentuan form. Salah satu contoh nilai yang ditolak oleh validasi adalah nilai Null pada judul Proyek, ketika ditolak form akan memberikan pesan "judul proyek tidak boleh kosong!" atau semacamnya. Mengandalkan jenis input atau pengaturan papan ketik juga belum cukup karena kedua hal tersebut hanya membatasi secara antarmuka pengguna, nyatanya tidak melakukan mekanisme penyaringan data. Pengguna bisa saja melakukan copas pada field yang menggunakan pengaturan papan ketik ataupun melakukan inspeksi elemen.

## Deklarasi Penggunaan AI (AI Disclosure)
Dalam proses pengerjaan tugas 8 ini, saya mengikuti seluruh arahan dari tutorial 9 dan ppt 10 tanpa menggunakan AI.
Saya membaca dan berusaha memahami setiap tahapan yang relevan dari tutorial 9 agar dapat diimplementasikan pada tugas ini. Beberapa bagian yang tidak tercover oleh tutorial (seperti penjelasan fungsi2 validasi) saya cari melalui ppt "10 - Flutter Layouts and Forms".


### TUGAS 9
### Informasi Proyek & Integrasi
- **URL Backend Django (PWS):** https://cheryl-mahira-myportofolio.pws.cs.ui.ac.id
- **Repository Backend Django:** https://github.com/pumpkleen/myportofolio

### Cara Menjalankan Aplikasi Secara Lokal
1. Instal seluruh dependensi Flutter:
   ```bash
   flutter pub get
   ```
2. Jalankan *code generation* untuk model JSON (`json_serializable`):
   ```bash
   dart run build_runner build --delete-conflicting-outputs
   ```
3. Jalankan aplikasi dengan menyuntikkan `API_BASE_URL` (server PWS atau lokal):
   ```bash
   flutter run --dart-define=API_BASE_URL=[https://cheryl-mahira-myportofolio.pws.cs.ui.ac.id](https://cheryl-mahira-myportofolio.pws.cs.ui.ac.id)
   ```

### Pertanyaan Reflektif

#### 1. Mengapa kita perlu membuat model Dart saat mengambil atau mengirim data JSON dari/ke web service? Apa risikonya jika langsung memakai `Map<String, dynamic>`?
Model Dart menjamin type safety, null safety, dan struktur kontrak data yang konsisten antara backend Django dan aplikasi Flutter. Dengan class model seperti Experience, setiap atribut memiliki tipe data yang pasti (String, String?, bool), mendukung autocomplete IDE, dan memusatkan logika konversi data pada fromJson() dan toJson().

Jika langsung memetakan Map<String, dynamic> di seluruh widget:
- Rentan runtime error: Kesalahan ketik nama key (misalnya `startedAt` vs `started_at`) atau nilai `null` yang tidak terduga baru terdeteksi saat aplikasi berjalan.
- Sulit dipelihara: Perubahan nama field di API Django memaksa kita mengubah string key di banyak file UI, bukan cukup di satu file model saja.

#### 2. Apa peran package `http` dan `json_serializable` (`build_runner`) dalam integrasi Flutter dengan Django REST Framework?
- http: Menangani komunikasi jaringan dengan backend DRF, seperti mengirim request `GET` untuk mengambil daftar/detail Experience, mengirim request `POST` dengan body JSON untuk membuat data baru, menyertakan header Content-Type dan Authorization: Token <token>, serta membaca kode status respons (`200`, `201`, `400`, `401`, `403`).
- json_serializable & build_runner: Menghasilkan file serialisasi otomatis (`*.g.dart`) dari anotasi pada model Dart. Dengan @JsonSerializable(fieldRename: FieldRename.snake) dan @JsonKey, pemetaan antara penamaan snake_case di Django (started_at, ended_at, is_ongoing) dan camelCase di Dart berjalan otomatis tanpa penulisan parser manual yang rawan bug.

#### 3. Bagaimana mekanisme autentikasi token (`TokenAuthentication`) dan manajemen sesi bekerja dari login hingga penanganan error `401`?
1. Login & Penyimpanan Sesi: Saat pengguna mengirim kredensial di LoginScreen, ApiClient mengirim POST ke /api/v1/auth/login/. Token yang dikembalikan Django disimpan melalui AuthState (ChangeNotifier / Provider) ke memori dan SharedPreferences agar sesi tetap aktif saat aplikasi dibuka kembali.
2. Proteksi Aksi & Header Otorisasi: Sebelum mengakses ExperienceFormPage, aplikasi memeriksa sesi menggunakan ensureLoggedIn(). Saat formulir disubmit, ApiClient.createExperience() melampirkan header Authorization: Token <token> pada request POST ke /api/v1/experiences/.
3. Penanganan 401 Unauthorized & Logout:** Jika token tidak valid atau sudah dihapus di server sehingga Django mengembalikan 401, aplikasi menangkap ApiException, memanggil AuthState.clearSession() untuk menghapus sesi lokal, menampilkan notifikasi SnackBar, dan mengarahkan pengguna kembali ke LoginScreen. Saat logout manual, aplikasi memanggil /api/v1/auth/logout/ untuk menghapus token di server sebelum membersihkan sesi lokal.

#### 4. Jelaskan alur pengambilan (`GET`) dan pengiriman (`POST`) data pada fitur Experience antara Flutter dan Django!
- Pengambilan Data (GET): ExperienceListScreen memanggil apiClient.getExperiences() yang mengirim HTTP GET ke /api/v1/experiences/. DRF (experience_list) menserialisasikan data melalui ExperienceSerializer menjadi JSON, lalu Flutter mengubahnya menjadi List<Experience> lewat Experience.fromJson() untuk ditampilkan di halaman daftar dan ExperienceDetailScreen
- Pengiriman Data (POST): Pengguna yang telah login mengisi ExperienceFormPage (judul, deskripsi, kategori, URL thumbnail, tanggal mulai, dan tanggal selesai). Setelah validasi sisi klien lolos, objek Experience dikonversi lewat toJson dan dikirim melalui HTTP POST ber-token ke /api/v1/experiences/. DRF memverifikasi autentikasi serta izin (IsPortfolioOwnerOrEditorOrReadOnly) memvalidasi payload di ExperienceSerializer, menyimpannya ke database, dan mengembalikan status 201 Created agar Flutter dapat memperbarui tampilan daftar Experience.

#### 5. Bagaimana penerapan *Continuous Integration* (CI) dengan GitHub Actions membantu kualitas kode dan distribusi aplikasi?
Workflow pada .github/workflows/main.yaml otomatis berjalan setiap kali ada push atau pull_request
- Job build (VeryGoodOpenSource/very_good_workflows): Menjalankan dart format --set-exit-if-changed, flutter analyze, dan flutter test untuk memastikan kode konsisten, bebas error analisis statis, dan lolos seluruh pengujian sebelum digabungkan.
- Job build_apk: Membangun APK rilis (flutter build apk --release) dengan menyuntikkan `--dart-define=API_BASE_URL=${{ vars.API_BASE_URL }} yang mengarah ke server PWS, lalu mengunggah app-release.apk sebagai artifact agar siap diunduh dan diuji.

### *AI Disclosure*
Dalam pengerjaan tugas ini, saya menggunakan bantuan AI (Gemini) sebagai alat bantu diskusi untuk *debugging* integrasi API Django REST Framework–Flutter (penyesuaian autentikasi token, serialisasi tanggal, dan penanganan status HTTP `401`/`403`), verifikasi konfigurasi CI GitHub Actions, serta penyusunan struktur dokumentasi `README.md`. Seluruh implementasi kode, pengujian lokal, dan verifikasi akhir telah diperiksa dan dijalankan sendiri.
