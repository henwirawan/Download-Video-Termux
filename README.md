# ▶ Download Video Termux

Download video YouTube, TikTok,Instagram, playlist, dan MP3
langsung dari Termux pakai yt-dlp.

by HenAz

GitHub : henwirawan

## Fitur

- Download 1 video dari link
- Download banyak link sekaligus
- Download playlist YouTube
- Download TikTok tanpa watermark
- Download Reels / Post
- Download MP3 / lagu saja
- Cek format video (list-formats)
- Update yt-dlp & script
- Lihat hasil download



## Cara Install di Termux

```bash
pkg update -y
pkg install -y git python ffmpeg
pip install -U yt-dlp
termux-setup-storage
git clone https://github.com/henwirawan/Download-Video-Termux.git
cd Download-Video-Termux
chmod +x download.sh
```

## Cara Pakai
```
bash download.sh
```

Pilih menu sesuai kebutuhan, lalu paste link video.

Contoh menu 1:
1. Pilih menu 1
2.  Paste link YouTube / TikTok / Instagram
3.   Tunggu download selesai 
Contoh menu 6 buat MP3:
1. Pilih menu 6
2. Paste link lagu / video
3. Hasilnya jadi file MP3

## Folder Hasil Download
Hasil download tersimpan di:
```
/data/data/com.termux/files/home/storage/downloads/VideoDownload
```
Atau di HP buka folder:
```
Download/VideoDownload
```
## Update yt-dlp
Kalau download mulai error, biasanya yt-dlp perlu update.
Pilih menu 8 di script, atau manual:
```
pip install -U yt-dlp
yt-dlp --version
```
## Catatan 
• Pastikan internet stabil pas download

• Video private / berbayar tidak bisa didownload 

• Instagram kadang butuh login / cookies 

• Gunakan buat keperluan pribadi, hormati hak cipta pemilik video  
## Lisensi
Bebas dipakai buat belajar dan keperluan pribadi.

## ☕ Donasi

Script ini gratis. Kalau bermanfaat dan mau traktir kopi,
boleh donasi seikhlasnya lewat Saweria:

**[Donasi via Saweria](https://saweria.co/HenAz)**

Terima kasih sudah pakai script ini.
