
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "Uso: $0 <IP_DO_ALVO>"
  exit 1
fi

target="$1"

if [[ ! "$target" =~ ^([0-9]{1,3}\.){3}[0-9]{1,3}$ ]]; then
  echo "Erro: endereco IPv4 invalido."
  exit 1
fi

echo "[+] Verificando alcance do alvo: $target"
ping -c 2 "$target"

echo "[+] Verificando porta FTP..."
timeout 5 bash -c "</dev/tcp/$target/21" >/dev/null 2>&1 && echo "  FTP aberto" || echo "  FTP indisponivel"

echo "[+] Verificando porta HTTP..."
timeout 5 bash -c "</dev/tcp/$target/80" >/dev/null 2>&1 && echo "  HTTP aberto" || echo "  HTTP indisponivel"

echo "[+] Verificando porta SMB..."
timeout 5 bash -c "</dev/tcp/$target/445" >/dev/null 2>&1 && echo "  SMB aberto" || echo "  SMB indisponivel"
