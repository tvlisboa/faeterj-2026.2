#!/bin/bash
# Exercício 2 - Compara dois números digitados pelo usuário (aceita decimais)

le_numero() {
    # $1 = texto do prompt ; imprime o número válido (usa . como separador decimal)
    local valor
    while true; do
        read -r -p "$1" valor
        valor=${valor//,/.}
        if [[ "$valor" =~ ^-?[0-9]+(\.[0-9]+)?$ ]]; then
            echo "$valor"
            return
        fi
        echo "Valor inválido. Digite apenas números." >&2
    done
}

n1=$(le_numero "Digite o numero 1 = ")
n2=$(le_numero "Digite o numero 2 = ")

resultado=$(awk -v a="$n1" -v b="$n2" 'BEGIN {
    if (a+0 > b+0) print "maior"
    else if (a+0 < b+0) print "menor"
    else print "igual"
}')

echo
case "$resultado" in
    maior) echo "Resultado: numero 1 é maior que numero 2" ;;
    menor) echo "Resultado: numero 1 é menor que numero 2" ;;
    igual) echo "Resultado: numero 1 é igual ao numero 2" ;;
esac
