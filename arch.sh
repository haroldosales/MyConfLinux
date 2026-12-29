#!/usr/bin/env bash
#
# arch.sh - Extrai usuários do /etc/passwd
#
# Autor:      Haroldo  Sales
# Manutenção: Haroldo Sales
#
# ------------------------------------------------------------------------ #
#  install program my personal
#
# ------------------------------------------------------------------------ #
# Histórico:

# ------------------------------------------------------------------------ #
# Testado em:
#   bash 5
# ------------------------------------------------------------------------ #


# ------------------VARIAVEIS-----------------------------------#
OFF="sudo  swapoff /swapfile"
CREATE="sudo  dd if=/dev/zero of=/swap/swapfile bs=1M count=22k status=progress"
PER="sudo  chmod 0600 /swapfile"
ATIVAR=" sudo mkswap -U clear /swa/swapfil"
LIGA="sudo swapon /swapfile"
MENSAGEM="Install pacman"
INSTALLPACMAN="sudo pacman -Syu php base-devel  jdk-openjdk  intellij-idea-community-edition nodejs npm discord git obs-studio vlc steam"
MENSAGEM2="Install Pamac"
INSTALLPAMAC="pamac install google-chrome visual-studio-code-insiders-bin spotify"


# ------------------------TESTE---------------------------------#

# --------------------------------------------------------------#


# -------------------FUNÇÕES------------------------------------#


# ---------------------------------------------------------------#

# ------------------------EXECUÇÃO-------------------------------#

MENSAGEM_USO="
  $(basename $0) - [OPÇÕES]

      -h - Menu de ajuda
      -v - Versão do programa
      -off - desativa swap file
      -cr - create volume
      -per - liberar sistema
      -at - ativar nas config
      -on - ligar
      -s - install pacman
      -m - install pamac
"

VERSAO="v1.5"
# ------------------------------------------------------------------------ #

# ------------------------------- EXECUÇÃO ----------------------------------------- #
while test -n "$1"
do
  case "$1" in
    -h) echo "$MENSAGEM_USO" && exit 0               ;;
    -v) echo "$VERSAO" && exit 0                     ;;
    -off) echo "off" && $OFF                         ;;
    -cr) echo "create" && $CREATE                    ;;
    -per)echo "liberaca permissao" && $PER           ;;
    -at)echo "ativar nas config" && $ATIVAR          ;;
    -on)echo "ativando no sistema" && %% $LIGAR      ;;
    -s) echo "install pacman" && $INSTALLPACMAN      ;;
    -m) echo "install pamac" && $INSTALLPAMAC        ;;
       *) echo "Opção inválida, valie o -h." && exit 1 ;;
 
 esac
  shift
done



echo "complete"


# ---------------------------------------------------------------#











# su passwd postgres

#su postgres

#initdb -D $lang  /var/lib/postgres/data/
