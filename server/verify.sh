#!/bin/bash

CONTAINERS=("rsalgados-tomcat" "rsalgados-jboss")
DOWNTIME_LOG="/tmp/downtime_monitor.txt"

echo "--- Status do Sistema [$(date +'%d/%m/%Y %H:%M:%S')] ---"

# Esse trecho aqui, é do requisito de "Os scripts devem retornar informações básicas como status da instância e tempo de atividade."

get_uptime() {
    local start_time=$(docker inspect -f '{{.State.StartedAt}}' "$1")
    local start_seconds=$(date -d "$start_time" +%s)
    local now_seconds=$(date +%s)
    local diff=$((now_seconds - start_seconds))
    
    printf "%dd %dh %dm" $((diff/86400)) $((diff%86400/3600)) $((diff%3600/60))
}

for CT in "${CONTAINERS[@]}"; do
    RUNNING=$(docker inspect -f '{{.State.Running}}' "$CT" 2>/dev/null)

    if [ "$RUNNING" == "true" ]; then
        UPTIME=$(get_uptime "$CT")
        echo -e "[ONLINE] $CT | Uptime: $UPTIME"
        sed -i "/^$CT:/d" "$DOWNTIME_LOG" 2>/dev/null
    else
        echo -e "[OFFLINE] $CT | Status: PARADO"
        
        STOP_ENTRY=$(grep "^$CT:" "$DOWNTIME_LOG")
        if [ -z "$STOP_ENTRY" ]; then
            STOP_TIME=$(date +%s)
            echo "$CT:$STOP_TIME" >> "$DOWNTIME_LOG"
            echo " > Marcador criado agora. Aguardando 60s..."
        else
            STOP_TIME=$(echo "$STOP_ENTRY" | cut -d':' -f2)
            NOW=$(date +%s)
            DIFF=$(( NOW - STOP_TIME ))

            if [ $DIFF -ge 60 ]; then
                echo " > Tempo atingido (${DIFF}s). Tentando docker start..."
                # O '|| echo' abaixo ajuda a ver se o comando falhou
                docker start "$CT" && echo " > Comando enviado com sucesso!" || echo " > ERRO ao tentar iniciar!"
                
                # Só removemos o marcador se o container realmente ficar de pé
                # Aguarda 2 segundos para ver se ele não vai "capotar"
                sleep 2
                STILL_RUNNING=$(docker inspect -f '{{.State.Running}}' "$CT")
                if [ "$STILL_RUNNING" == "true" ]; then
                     sed -i "/^$CT:/d" "$DOWNTIME_LOG"
                else
                     echo " > AVISO: O container tentou subir mas parou imediatamente (Crash Loop)."
                fi
            else
                echo " > Ainda no aguardo: ${DIFF}s passados."
            fi
        fi
    fi
done
echo "=================================================="
