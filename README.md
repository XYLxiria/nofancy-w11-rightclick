# Windows 11 Classic Context Menu Switcher

Skrip batch (`.bat`) ringan untuk langsung menampilkan menu klik kanan klasik bergaya **Windows 10** di **Windows 11** tanpa perlu menekan *Show more options* (`Shift + F10`), lengkap dengan opsi untuk mengembalikannya ke tampilan bawaan Windows 11.

## Daftar File

| Nama File | Fungsi |
| :--- | :--- |
| `Enable_Classic_Menu.bat` | Mengaktifkan menu klik kanan klasik (Windows 10) secara permanen. |
| `Restore_Win11_Menu.bat` | Mengembalikan tampilan menu klik kanan ke bawaan Windows 11. |

## Cara Menggunakan

1. **Unduh atau Clone** repositori ini ke komputer kamu:
   ```bash
   git clone https://github.com
   ```
   *(Atau klik **Code > Download ZIP** lalu ekstrak filenya).*
2. Klik ganda (*double-click*) pada **`Enable_Classic_Menu.bat`**.
3. Layar dan *taskbar* akan berkedip sesaat karena proses **Windows Explorer** dimulai ulang otomatis untuk menerapkan perubahan.
4. Selesai. Tekan tombol apa saja untuk menutup jendela Command Prompt.

> **Catatan:** Untuk kembali ke menu modern Windows 11, cukup jalankan **`Restore_Win11_Menu.bat`** dengan cara yang sama.

## Cara Kerja Teknis

Skrip ini memodifikasi kunci registry pada profil pengguna aktif (`HKEY_CURRENT_USER`), sehingga **tidak memerlukan hak akses Administrator** dan aman untuk sistem:

- **Aktivasi Menu Klasik:** Menambahkan entri kosong pada CLSID `{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` untuk memaksa Windows memuat *context menu handler* klasik.
- **Restorasi Menu Windows 11:** Menghapus kunci CLSID tersebut agar Windows kembali menggunakan antarmuka XAML modern bawaannya.
- **Auto-Refresh:** Menjalankan `taskkill /f /im explorer.exe` dan `start explorer.exe` agar perubahan langsung aktif tanpa perlu *restart* PC.

## Kompatibilitas

- Windows 11 (Semua versi: 21H2, 22H2, 23H2, 24H2, dan terbaru)
