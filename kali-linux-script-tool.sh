#!/bin/bash

# Renk Tanımlamaları
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m' # Renk Sıfırlama

# Gerekli araçların kontrolü
check_dependencies() {
    for cmd in figlet toilet lolcat; do
        if ! command -v $cmd &> /dev/null; then
            echo -e "${RED}[!] Hata: '$cmd' yüklü değil!${NC}"
            echo -e "${YELLOW}[*] Kurmak için: sudo apt install $cmd -y${NC}"
            exit 1
        fi
    done
}

# Açılış Animasyonu (Giriş Ekranı)
splash_screen() {
    clear
    echo -e "\n\n"
    toilet -f future "   SYSTEM BOOTING..." | lolcat -a -d 2
    sleep 0.5
    clear
    echo -e "\n"
    figlet -f slant "BANNER STUDIO" | lolcat
    echo "==========================================================" | lolcat
    echo "       Terminal ASCII & Renkli Yazı Oluşturma Aracı" | lolcat
    echo "==========================================================" | lolcat
    sleep 1.2
}

# Ana Menü
main_menu() {
    while true; do
        clear
        toilet -f standard "ASCII STUDIO" | lolcat
        echo -e "${CYAN}----------------------------------------------------------${NC}"
        echo -e "${YELLOW}[1]${NC} İçi Dolu Rengarenk Büyük Yazı (Toilet + Lolcat)"
        echo -e "${YELLOW}[2]${NC} Farklı Yazı Stili (Font) Seçerek Yazı Yazma (Figlet)"
        echo -e "${YELLOW}[3]${NC} Metalik & Gölgeli Efektli Yazı (Toilet Metal)"
        echo -e "${YELLOW}[4]${NC} Çerçeveli Kutu İçinde Banner (Box Border)"
        echo -e "${YELLOW}[5]${NC} Özel Sistem & IP Bilgi Kartı Oluşturucu"
        echo -e "${YELLOW}[6]${NC} Oluşturulan Banner'ı Dosyaya (.txt / .bashrc) Kaydet"
        echo -e "${RED}[0]${NC} Çıkış"
        echo -e "${CYAN}----------------------------------------------------------${NC}"
        read -p "Seçiminiz [0-6]: " choice

        case $choice in
            1)
                read -p "Yazılacak metni girin: " text
                clear
                toilet -f bigmono9 "$text" | lolcat
                pause
                ;;
            2)
                echo -e "\n${CYAN}Mevcut Popüler Fontlar:${NC} slant, banner, block, bubble, digital, ivrit, lean, mini, script, shadow, small, standard"
                read -p "Kullanmak istediğiniz font adını yazın: " font
                read -p "Yazılacak metni girin: " text
                clear
                figlet -f "$font" "$text" | lolcat
                pause
                ;;
            3)
                read -p "Yazılacak metni girin: " text
                clear
                toilet -f mono12 -F metal "$text"
                pause
                ;;
            4)
                read -p "Çerçeve içine alınacak metni girin: " text
                clear
                toilet -f term -F border --gay "$text"
                echo ""
                toilet -f small -F border "$text" | lolcat
                pause
                ;;
            5)
                clear
                figlet -f small "SYSTEM INFO" | lolcat
                echo "----------------------------------------" | lolcat
                echo "Kullanıcı  : $(whoami)" | lolcat
                echo "Hostname   : $(hostname)" | lolcat
                echo "İşletim S. : $(uname -o)" | lolcat
                echo "Çekirdek   : $(uname -r)" | lolcat
                echo "Yerel IP   : $(hostname -I | awk '{print $1}')" | lolcat
                echo "Tarih      : $(date '+%d.%m.%Y %H:%M')" | lolcat
                echo "----------------------------------------" | lolcat
                pause
                ;;
            6)
                read -p "Kaydedilecek metni girin: " text
                read -p "Dosya adı ne olsun? (örn: banner.txt): " filename
                figlet -f slant "$text" > "$filename"
                echo -e "${GREEN}[+] '$filename' başarıyla kaydedildi!${NC}"
                echo -e "${YELLOW}[*] Terminalin her açılışında görünmesi için şu komutu kullanabilirsin:${NC}"
                echo "    echo 'cat $(pwd)/$filename | lolcat' >> ~/.bashrc"
                pause
                ;;
            0)
                echo -e "\n${GREEN}Görüşmek üzere!${NC}" | lolcat
                exit 0
                ;;
            *)
                echo -e "${RED}[!] Geçersiz seçim, tekrar deneyin.${NC}"
                sleep 1
                ;;
        esac
    done
}

# Bekleme Fonksiyonu
pause() {
    echo ""
    read -p "Ana menüye dönmek için [Enter] tuşuna basın..."
}

# Başlangıç
check_dependencies
splash_screen
main_menu