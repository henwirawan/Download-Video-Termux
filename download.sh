#!/bin/bash
M='\033[1;31m'; H='\033[1;32m'; K='\033[1;33m'; B='\033[1;36m'; P='\033[1;37m'; N='\033[0m'
# DOWNLOAD VIDEO LENGKAP - TERMUX
# Support: YT, TikTok, IG, FB, Twitter/X, dll

FOLDER=~/storage/downloads/VideoDownload
mkdir -p "$FOLDER"
cd "$FOLDER" || exit

# Warna
H='\033[1;32m'
K='\033[1;33m'
M='\033[1;31m'
B='\033[1;34m'
N='\033[0m'

pilih_kualitas() {
  echo ""
  echo -e "${K}Pilih Kualitas:${N}"
  echo -e " ${H}1${N}. Terbaik / HD"
  echo -e " ${H}2${N}. 720p"
  echo -e " ${H}3${N}. 480p - Hemat Kuota"
  echo -e " ${H}4${N}. 360p - Paling Hemat"
  read -p "Pilih [1-4] (default 1): " PK
  case $PK in
    2) FORMAT='bestvideo[height<=720]+bestaudio/best[height<=720]' ;;
    3) FORMAT='bestvideo[height<=480]+bestaudio/best[height<=480]' ;;
    4) FORMAT='bestvideo[height<=360]+bestaudio/best[height<=360]' ;;
    *) FORMAT='bestvideo+bestaudio/best' ;;
  esac
}

download_biasa() {
  local LINK="$1"
  local FORMAT="$2"
  # IG / FB pake format best biar gak error
  if echo "$LINK" | grep -qi "instagram.com\|facebook.com\|fb.watch"; then
    yt-dlp -f "best" --merge-output-format mp4 --no-playlist -o "%(title)s.%(ext)s" "$LINK"
  else
    yt-dlp -f "$FORMAT" --merge-output-format mp4 --no-playlist -o "%(title)s.%(ext)s" "$LINK"
  fi
}

while true; do
clear
echo -e "${P}      DOWNLOAD VIDEO TERMUX${N}"
echo -e "${M}        ▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄▄${N}"
echo -e "${M}      ██  DOWNLOAD  ██${N}"
echo -e "${P}     ██   ▶  VIDEO   ██${N}"
echo -e "${P}      ██   by HenAz ██${N}"
echo -e "${P}        ▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀▀${N}"
echo -e "${K}====================================${N}"
echo -e "yt-dlp : $(yt-dlp --version 2>/dev/null)"
echo -e "Folder : $FOLDER"
echo -e "${K}====================================${N}"
echo -e "${B}1.${N} Download 1 Video"
echo -e "${B}2.${N} Download Banyak Link Sekaligus"
echo -e "${B}3.${N} Download Playlist YouTube"
echo -e "${B}4.${N} Download TikTok Tanpa Watermark"
echo -e "${B}5.${N} Download Instagram (Reels/Post)"
echo -e "${B}6.${N} Download MP3 / Lagu Saja"
echo -e "${B}7.${N} Cek Format Video (list-formats)"
echo -e "${B}8.${N} Update yt-dlp & Script"
echo -e "${B}9.${N} Lihat Hasil Download"
echo -e "${M}0.${N} Keluar"
echo -e "${K}====================================${N}"
read -p "Pilih menu [0-9]: " MENU

case $MENU in
  1)
    read -p "Masukin link: " LINK
    [ -z "$LINK" ] && echo "Link kosong!" && sleep 1 && continue
    pilih_kualitas
    echo "Download..."
    download_biasa "$LINK" "$FORMAT"
    echo -e "${H}Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  2)
    pilih_kualitas
    echo ""
    echo "Paste link, satu per baris. ENTER 2x kalau udah."
    echo "----------------------------------"
    LIST=()
    while IFS= read -r line; do [[ -z "$line" ]] && break; LIST+=("$line"); done
    TOTAL=${#LIST[@]}
    echo "Total: $TOTAL video"
    for i in "${!LIST[@]}"; do
      echo "=== [$((i+1))/$TOTAL] ${LIST[$i]} ==="
      download_biasa "${LIST[$i]}" "$FORMAT"
    done
    echo -e "${H}Semua Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  3)
    read -p "Masukin link Playlist: " LINK
    pilih_kualitas
    echo "Download playlist..."
    yt-dlp -f "$FORMAT" --merge-output-format mp4 --yes-playlist -o "%(playlist_index)s - %(title)s.%(ext)s" "$LINK"
    echo -e "${H}Playlist Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  4)
    read -p "Masukin link TikTok: " LINK
    echo "Download TikTok tanpa watermark..."
    yt-dlp -f "best" --merge-output-format mp4 --no-playlist -o "%(title)s [TikTok].%(ext)s" "$LINK"
    echo -e "${H}Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  5)
    read -p "Masukin link Instagram: " LINK
    echo "Download Instagram..."
    yt-dlp -f "best" --merge-output-format mp4 --no-playlist -o "%(title)s [IG].%(ext)s" "$LINK"
    echo -e "${H}Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  6)
    read -p "Masukin link (YT/TikTok/IG): " LINK
    echo "Download MP3..."
    yt-dlp -x --audio-format mp3 --audio-quality 0 --no-playlist -o "%(title)s.%(ext)s" "$LINK"
    echo -e "${H}MP3 Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  7)
    read -p "Masukin link: " LINK
    yt-dlp --list-formats "$LINK"
    read -p "Enter untuk lanjut..."
    ;;
  8)
    echo "Update yt-dlp..."
    yt-dlp -U 2>/dev/null || pip install --upgrade yt-dlp 2>/dev/null || pkg upgrade yt-dlp -y
    echo "Versi baru: $(yt-dlp --version)"
    echo -e "${H}Update Beres!${N}"; read -p "Enter untuk lanjut..."
    ;;
  9)
    echo "Isi folder:"
    ls -lh "$FOLDER"
    read -p "Enter untuk lanjut..."
    ;;
  0)
    echo "Bye bro!"
    exit 0
    ;;
  *)
    echo "Pilihan salah!"; sleep 1
    ;;
esac
done
