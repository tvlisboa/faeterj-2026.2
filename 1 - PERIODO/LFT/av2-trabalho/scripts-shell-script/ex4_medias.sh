#!/bin/bash
# Exercício 4 - Média de duas notas de vários alunos (vetores + função)

nomes=()
medias=()

# Função: recebe as duas notas por parâmetro ($1 e $2) e imprime a média
calcula_media() {
    awk -v n1="$1" -v n2="$2" 'BEGIN { printf "%.2f", (n1 + n2) / 2 }'
}

# Lê uma nota válida (0 a 10); aceita vírgula ou ponto
le_nota() {
    local valor
    while true; do
        read -r -p "$1" valor
        valor=${valor//,/.}
        if [[ "$valor" =~ ^[0-9]+(\.[0-9]+)?$ ]] \
           && awk -v v="$valor" 'BEGIN { exit !(v >= 0 && v <= 10) }'; then
            echo "$valor"
            return
        fi
        echo "Nota inválida. Digite um valor entre 0 e 10." >&2
    done
}

continua="S"
while [ "$continua" = "S" ] || [ "$continua" = "s" ]
do
    read -r -p "Nome do aluno: " nome
    if [ -z "$nome" ]; then
        echo "Nome não pode ser vazio."
        continue
    fi
    nota1=$(le_nota "Nota 1: ")
    nota2=$(le_nota "Nota 2: ")

    media=$(calcula_media "$nota1" "$nota2")

    nomes+=("$nome")
    medias+=("$media")

    read -r -p "Cadastrar outro aluno? [S/N] " continua
done

echo
if [ "${#nomes[@]}" -eq 0 ]; then
    echo "Nenhum aluno cadastrado."
    exit 0
fi

printf "%-20s %-9s %s\n" "NOME" "MÉDIA" "SITUAÇÃO"
printf "%-20s %-8s %s\n" "--------------------" "-----" "---------"
for i in "${!nomes[@]}"; do
    if awk -v m="${medias[$i]}" 'BEGIN { exit !(m >= 6.00) }'; then
        situacao="Aprovado"
    else
        situacao="Reprovado"
    fi
    printf "%-20s %-8s %s\n" "${nomes[$i]}" "${medias[$i]}" "$situacao"
done
