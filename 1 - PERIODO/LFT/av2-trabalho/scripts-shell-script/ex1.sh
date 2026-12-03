#!/bin/bash
# Exercício 1 - Verifica/cria o diretório ~/LFT/Ex1Script

DIR="$HOME/LFT/Ex1Script"

if [ -d "$DIR" ]; then
    echo "Diretório já existe"
    exit 0
fi

echo "O diretório $DIR não existe."
read -r -p "Deseja criá-lo? (n = sair / qualquer outra tecla = criar): " resp

if [ "$resp" = "n" ] || [ "$resp" = "N" ]; then
    echo "Encerrando o script."
    exit 0
fi

if mkdir -p "$DIR"; then
    echo "Diretório $DIR criado com sucesso."
else
    echo "Erro ao criar o diretório." >&2
    exit 1
fi
