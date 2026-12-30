#!/usr/bin/env bash
set -o pipefail

CLI="/home/lucas/.local/bin/arduino-cli"
subcmd="${1:-}"

trap 'printf "\033[1;33m⚠ Comando interrompido pelo usuário.\033[0m\n"; exit 130' INT TERM

if [[ "$subcmd" == "compile" || "$subcmd" == "upload" ]]; then
  "$CLI" "$@" 2>&1 | awk -v reset="\033[0m" \
                       -v red="\033[1;31m" \
                       -v yellow="\033[1;33m" \
                       -v green="\033[1;32m" '
    /^\/home\/lucas\/\.arduino15\/packages\/.*\/(avr-gcc|avr-g\+\+|avr-ar|avr-objcopy|avr-size) / {
      next
    }
    /(^|[^[:alnum:]_])(fatal error:|error:|undefined reference to|collect2: error|avrdude: .*error|failed uploading|no upload port|permission denied)/ {
      print red $0 reset
      next
    }
    /(^|[^[:alnum:]_])(warning:|avrdude: .*warning)/ {
      print yellow $0 reset
      next
    }
    {
      print $0
    }
  '
  status=${PIPESTATUS[0]}

  case "$status" in
    0)
      if [[ "$subcmd" == "upload" ]]; then
        printf '\033[1;32m✔ Upload concluído com sucesso.\033[0m\n'
      else
        printf '\033[1;32m✔ Compilação concluída com sucesso.\033[0m\n'
      fi
      ;;
    130)
      printf '\033[1;33m⚠ %s cancelado.\033[0m\n' "$subcmd"
      ;;
    *)
      if [[ "$subcmd" == "upload" ]]; then
        printf '\033[1;31m✖ Falha no upload (código %s). Verifique cabo, porta serial (-p) e placa.\033[0m\n' "$status"
      else
        printf '\033[1;31m✖ Falha na compilação (código %s). Revise os erros acima.\033[0m\n' "$status"
      fi
      ;;
  esac

  exit "$status"
else
  exec "$CLI" "$@"
fi
