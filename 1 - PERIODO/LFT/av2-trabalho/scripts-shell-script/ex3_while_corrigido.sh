#!/bin/bash
# Versão corrigida do script "Exemplo While" (contador em loop)
echo "Exemplo While"
roda=true
while $roda
do
  cont=1
  while [ $cont -le 5 ]
  do
    echo "Contador = $cont."
    (( cont++ ))
    sleep 1
  done

  read -r -p "Deseja continuar contando? [S/N] " opcao
  if [ "$opcao" = "S" ] || [ "$opcao" = "s" ]; then
    roda=true
  else
    echo "NEGOU"
    roda=false
  fi
done
echo "Loop executado"
