#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

ambiente=${1:?Informe hml ou prod}
imagem=${2:?Informe a imagem por digest}
versao=${3:?Informe a versao}

case "$ambiente" in
    hml) porta=8100 ;;
    prod) porta=8101 ;;
    *) echo "Ambiente invalido"; exit 1 ;;
esac

if [[ ! "$imagem" =~ @sha256:[a-f0-9]{64}$ ]]; then
    echo "Informe uma imagem por digest."
    exit 1
fi

anterior=$(docker inspect \
    --format '{{.Config.Image}}' \
    "projeto-$ambiente-app-1")

versao_anterior=$(curl -fsS "http://127.0.0.1:$porta" |
    sed -n 's/.*<h2>Versão \(.*\)<\/h2>.*/\1/p')

aplicar() {
    export APP_IMAGE="$1"

    docker compose -p "projeto-$ambiente" \
        -f "deploy/$ambiente/compose.yaml" pull &&

    docker compose -p "projeto-$ambiente" \
        -f "deploy/$ambiente/compose.yaml" \
        up -d --no-build --wait --wait-timeout 60 &&

    pagina=$(curl -fsS --max-time 10 \
        "http://127.0.0.1:$porta") &&

    grep -Fq "<h2>Versão $2</h2>" <<< "$pagina"
}

if aplicar "$imagem" "$versao"; then
    echo "Deploy validado: $ambiente - $versao"
    echo "Imagem: $imagem"
    exit 0
fi

echo "Candidata rejeitada: $versao"
echo "Iniciando rollback automatico..."

if aplicar "$anterior" "$versao_anterior"; then
    echo "Rollback confirmado: $versao_anterior"
else
    echo "Falha no rollback."
fi

exit 1
