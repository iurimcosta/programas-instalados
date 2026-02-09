#!/bin/bash

# Encerra o script se houver erro em qualquer comando
set -e

echo "#########################################################"
echo "###   INICIANDO INSTALAÇÃO AUTOMATIZADA (ZORIN OS)    ###"
echo "#########################################################"

# 1. Atualizar cache e instalar dependências básicas para downloads e repositórios
echo "[+] Atualizando sistema e instalando dependências..."
sudo apt update
sudo apt install -y curl wget gnupg ca-certificates software-properties-common apt-transport-https

# 2. Google Chrome
# O Chrome não está nos repositórios padrão, baixamos o .deb direto do Google.
echo "[+] Instalando Google Chrome..."
if ! command -v google-chrome &> /dev/null; then
    wget -q https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
    sudo apt install -y ./google-chrome-stable_current_amd64.deb
    rm google-chrome-stable_current_amd64.deb
    echo "    -> Chrome instalado com sucesso."
else
    echo "    -> Google Chrome já está instalado."
fi

# 3. Node.js (Versão 22 LTS)
# Você usa a v22.16.0 no Windows. O repositório padrão do Zorin traz versões antigas.
# Usamos o script da NodeSource para forçar a v22.
echo "[+] Configurando Node.js v22 (LTS)..."
if ! command -v node &> /dev/null || [[ $(node -v) != v22* ]]; then
    curl -fsSL https://deb.nodesource.com/setup_22.x | sudo -E bash -
    sudo apt install -y nodejs
    echo "    -> Node.js v22 instalado."
else
    echo "    -> Node.js v22 já está configurado."
fi

# 4. qBittorrent (Versão 5.x)
# Você usa a v5.1.0. O apt padrão costuma travar na v4.x.
# Adicionamos o PPA oficial da equipe qBittorrent.
echo "[+] Instalando qBittorrent (Última versão estável)..."
if ! command -v qbittorrent &> /dev/null; then
    sudo add-apt-repository ppa:qbittorrent-team/qbittorrent-stable -y
    sudo apt update
    sudo apt install -y qbittorrent
    echo "    -> qBittorrent instalado."
else
    echo "    -> qBittorrent já está instalado."
fi

# 5. VLC Media Player
# A versão do repositório oficial costuma ser suficiente e estável (3.0.x).
echo "[+] Instalando VLC Media Player..."
sudo apt install -y vlc

# 6. Pacotes SNAP (Termius e Postman)
# O Zorin OS suporta Snap nativamente. Essas ferramentas funcionam melhor via Snap (atualização automática).
echo "[+] Verificando e instalando pacotes Snap..."

# Termius
if snap list | grep -q termius-app; then
    echo "    -> Termius já está instalado."
else
    echo "    -> Instalando Termius..."
    sudo snap install termius-app
fi

# Postman
if snap list | grep -q postman; then
    echo "    -> Postman já está instalado."
else
    echo "    -> Instalando Postman..."
    sudo snap install postman
fi

# Limpeza final
echo "[+] Limpando pacotes desnecessários..."
sudo apt autoremove -y

echo ""
echo "#########################################################"
echo "###           INSTALAÇÃO CONCLUÍDA COM SUCESSO        ###"
echo "#########################################################"
echo "Nota: Pode ser necessário reiniciar o terminal para o Node.js funcionar corretamente."
