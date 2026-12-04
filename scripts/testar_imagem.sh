#!/bin/bash
set -e

IMAGEM="${1:?Informe a imagem e a tag}"

docker run -d --name teste-imagem -p 8099:80 "$IMAGEM"

trap 'docker rm -f teste-imagem' EXIT

curl --fail --retry 10 --retry-connrefused --retry-all-errors --retry-delay 2 http://localhost:8099

echo "Teste da imagem concluido com sucesso."
