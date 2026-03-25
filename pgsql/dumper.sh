#!/bin/bash

CONTAINER="postgres-rsalgados"
DB="rsalgados"
USER="postgres"
DUMP_DIR="./dump"

STATUS=$(docker inspect -f '{{.State.Running}}' $CONTAINER 2>/dev/null)

echo "--- Gerenciador de Banco de Dados ---"
if [ "$STATUS" == "true" ]; then
    START_TIME=$(docker inspect -f '{{.State.StartedAt}}' $CONTAINER)
    UPTIME=$(date -d "$START_TIME" +'%Hh %Mm')
    echo "Status: [Ativo] | Uptime: $UPTIME"
else
    echo "Status: [INATIVO] | Atenção: O container do banco está parado!"
fi
echo "-------------------------------------"

mkdir -p "$DUMP_DIR"

echo "O que você deseja fazer?"
echo "1 - Fazer dump"
echo "2 - Restaurar dump"
read -p "Escolha (1 ou 2): " opcao

if [ "$opcao" == "1" ]; then
    if [ "$STATUS" != "true" ]; then echo "Erro: Banco offline."; exit 1; fi
    
    DATA=$(date +%d_%m)
    FILE="$DUMP_DIR/dump${DATA}.sql"
    echo "Fazendo dump para $FILE..."
    docker exec -t $CONTAINER pg_dump -U $USER $DB > "$FILE"
   
    ls -tp $DUMP_DIR/dump*.sql | grep -v '/$' | tail -n +3 | xargs -I {} rm -- {}
    echo "Concluído."

elif [ "$opcao" == "2" ]; then
    if [ "$STATUS" != "true" ]; then echo "Erro: Banco offline."; exit 1; fi
    
    echo "Dumps disponíveis:"
    ls $DUMP_DIR
    read -p "Digite o nome do arquivo: " FILE
    
    if [ ! -f "$DUMP_DIR/$FILE" ]; then echo "Arquivo inexistente!"; exit 1; fi

    echo "Restaurando $FILE..."
    cat "$DUMP_DIR/$FILE" | docker exec -i $CONTAINER psql -U $USER $DB
    echo "Concluído."
else
    echo "Opção inválida."
fi
