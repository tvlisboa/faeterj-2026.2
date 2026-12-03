#!/bin/bash
# MODELO do Exercício 3 (helpdesk animal em loop)
# ATENÇÃO: este NÃO é o script original do PDF ShellScript_parte2.
# Ele mostra só o esqueleto do loop. Cole o miolo do seu helpdesk
# dentro do bloco marcado.

continuar=true

while $continuar
do
    # ===== COLE AQUI O CONTEÚDO ORIGINAL DO HELPDESK ANIMAL =====
    echo "(aqui roda o helpdesk original)"
    # ============================================================

    read -r -p "Deseja executar novamente? [S/N] " opcao
    if [ "$opcao" = "S" ] || [ "$opcao" = "s" ]; then
        continuar=true
    else
        continuar=false
    fi
done

echo "Saindo do helpdesk. Até mais!"
