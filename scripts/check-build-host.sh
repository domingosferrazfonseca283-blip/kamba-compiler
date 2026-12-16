#!/data/data/com.termux/files/usr/bin/bash
set -u

fail=0
info() { printf '[INFO] %s\n' "$1"; }
warn() { printf '[AVISO] %s\n' "$1"; }
ok() { printf '[OK] %s\n' "$1"; }

printf '%s\n' 'KambaOS - verificação do ambiente de compilação'
printf '%s\n' '================================================'

os="$(uname -s 2>/dev/null || printf unknown)"
arch="$(uname -m 2>/dev/null || printf unknown)"
info "Sistema: $os"
info "Arquitetura: $arch"

if [ "$os" != Linux ]; then
  warn "AOSP deve ser compilado num ambiente Linux suportado."
  fail=1
fi

case "$arch" in
  x86_64|amd64) ok "Arquitetura x86_64 detetada." ;;
  *)
    warn "Arquitetura não x86_64. Este ambiente não é recomendado/suportado para a compilação AOSP completa."
    fail=1
    ;;
esac

if [ -n "${PREFIX:-}" ] && printf '%s' "$PREFIX" | grep -q '/com.termux/'; then
  warn "Termux detetado. Usa o telefone para recolha de informação e desenvolvimento leve; compila AOSP numa máquina Linux x86_64."
  fail=1
fi

for cmd in git python3; do
  if command -v "$cmd" >/dev/null 2>&1; then
    ok "$cmd encontrado: $(command -v "$cmd")"
  else
    warn "$cmd não encontrado."
    fail=1
  fi
done

if command -v repo >/dev/null 2>&1; then
  ok "repo encontrado: $(command -v repo)"
else
  warn "repo não encontrado. Instala-o seguindo a documentação oficial AOSP."
  fail=1
fi

if command -v df >/dev/null 2>&1; then
  avail_kb="$(df -Pk . 2>/dev/null | awk 'NR==2 {print $4}')"
  if [ -n "$avail_kb" ]; then
    avail_gb=$((avail_kb / 1024 / 1024))
    info "Espaço livre no volume atual: ${avail_gb} GiB"
    if [ "$avail_gb" -lt 250 ]; then
      warn "Menos de 250 GiB livres. Confirma os requisitos da branch AOSP antes de prosseguir."
      fail=1
    fi
  fi
fi

if [ -r /proc/meminfo ]; then
  mem_kb="$(awk '/MemTotal/ {print $2}' /proc/meminfo)"
  if [ -n "$mem_kb" ]; then
    mem_gb=$((mem_kb / 1024 / 1024))
    info "RAM detetada: ${mem_gb} GiB"
    if [ "$mem_gb" -lt 16 ]; then
      warn "Menos de 16 GiB de RAM. A compilação pode falhar ou ser muito lenta; confirma os requisitos oficiais."
      fail=1
    fi
  fi
fi

printf '\n'
if [ "$fail" -eq 0 ]; then
  ok "Verificação preliminar concluída. Confirma os requisitos da branch AOSP escolhida."
  exit 0
fi

warn "Ambiente não validado para compilar AOSP. Nenhuma alteração foi feita ao sistema."
exit 1
