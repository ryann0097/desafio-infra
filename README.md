# Desafio Técnico - Infraestrutura 

Este repositório contém a solução para o desafio técnico de infraestrutura, utilizando como base em um projeto pessoal, **RSalgados**, um sistema de gestão de pedidos em desenvolvimento. O foco desta atividade é demonstrar habilidades em **Dockerização**, **Servidores de Aplicação (Tomcat/WildFly)** e **Automação via Shell Script**.

## Estrutura do Projeto

O projeto foi organizado para separar a camada de persistência da camada de aplicação:

```text
.
├── pgsql/                # Infraestrutura do Banco de Dados
│   ├── docker-pgsql.yaml # Compose para PostgreSQL
│   ├── dumper.sh         # Script de Backup/Restore com auto-limpeza
│   └── dump/             # Armazenamento de dumps SQL
└── server/               # Infraestrutura de Aplicação
    ├── ROOT.war          # Aplicação Spring Boot 4 / Java 21
    ├── server-compose.yml# Compose para Tomcat 10 e WildFly 31
    └── verify.sh         # Script de Monitoramento, Uptime e Auto-healing
```

---

## Configuração de ambiente

### Pré-requisitos
* Docker e Docker Compose instalados.
* Porta 8081 (Tomcat), 8082 (WildFly) e 5432 (Postgres) disponíveis.

### Passo 1: Subir o Banco de Dados
```bash
cd pgsql
docker compose -f docker-pgsql.yaml up -d
```

### Passo 2: Subir os Servidores de Aplicação
```bash
cd ../server
docker compose -f server-compose.yml up -d
```

---

## Scripts

### 1. Monitoramento e Auto-healing (`verify.sh`)
Este script atende aos requisitos de verificação de instâncias e possui lógica de recuperação automática.

* **O que faz:** Verifica se o Tomcat e o JBoss (WildFly) estão rodando, calcula o **Uptime** (tempo de atividade) e reporta o status.
* **Lógica Extra:** Caso uma instância esteja parada por **mais de 1 minuto**, o script inicializa o container automaticamente.
* **Como rodar:**
    ```bash
    ./server/verify.sh
    ```
> **Dica:** Para monitoramento contínuo em tempo real, utilize: `watch -n 1 ./server/verify.sh`
---
> **Extra:** Para conseguir rodar de minuto em minuto, continuamente, siga os seguintes passos:

1.  **Caminho Absoluto:** Primeiro, identifique o caminho completo do script em sua máquina:
    ```bash
    realpath server/verify.sh
    ```
2.  **Edição do Crontab:** Abra o editor de tarefas do sistema:
    ```bash
    crontab -e
    ```
3.  **Configuração do Agendamento:** Adicione a seguinte linha ao final do arquivo (substituindo pelo seu caminho real):
    ```cron
    * * * * * /home/<seu-user>/desafio-tecnico-esig-infra/server/verify.sh >> /tmp/monitor_rsalgados.log 2>&1
    ```
4.  **Verificação:** Para confirmar que o agendamento está ativo, liste as tarefas:
    ```bash
    crontab -l
    ```
---

### 2. Dump do banco PostgreSQL (`dumper.sh`)
Facilita a manutenção do banco de dados PostgreSQL.

* **Funcionalidades:** Realiza dump completo, restaura arquivos existentes e realiza a **limpeza automática** (mantém apenas os 2 backups mais recentes para otimizar espaço e evitar acidentes de remoção).
* **Como rodar:**
    ```bash
    ./pgsql/dumper.sh
    ```
---

## 📋 Detalhes da Aplicação (RSalgados)

Decidi utilizar o projeto **RSalgados** para este desafio por ser uma aplicação real e própria em Spring Boot.

**Principais Tecnologias Utilizadas:**
* **Java 21 & Spring Boot 4:** Utilizando as versões mais recentes para compatibilidade com Jakarta EE 10.
* **Containers:** Deploy realizado via `.war` em **Tomcat 10.1** e **WildFly 31.0**.
* **Banco de Dados:** PostgreSQL para persistência e H2 (em memória) para testes rápidos de deploy.

| Servidor | URL de Acesso | Porta |
| :--- | :--- | :--- |
| **Tomcat** | `http://localhost:8081/` | 8080 (Mapped to 8081) |
| **WildFly** | `http://localhost:8082/` | 8080 (Mapped to 8082) |
| **H2 Console** | `http://localhost:8081/h2-console` | Interna |
