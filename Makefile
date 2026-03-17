# ============================================
# 🐳 Makefile - API Memorial (MySQL)
# ============================================

# Container principal
SERVICE=db-mysql-memorial

# Banco
DB_NAME=memorial

# Porta
DB_PORT=3308

# --------------------------------------------
# 🧱 Comandos principais
# --------------------------------------------

up:
	@echo "🚀 Subindo containers..."
	docker compose up -d

down:
	@echo "🧹 Parando e removendo containers..."
	docker compose down

restart:
	@echo "🔄 Reiniciando containers..."
	docker compose down && docker compose up -d

logs:
	@echo "📜 Logs do MySQL..."
	docker compose logs -f $(SERVICE)

bash:
	@echo "🐚 Acessando shell do container MySQL..."
	docker exec -it $(SERVICE) bash

mysql:
	@echo "💻 Acessando MySQL como root..."
	docker exec -it $(SERVICE) mysql -u root -p

status:
	@echo "📊 Status dos containers..."
	@docker ps --filter "name=$(SERVICE)"

# --------------------------------------------
# 💾 Backup & Restore
# --------------------------------------------

backup:
	@echo "💾 Gerando backup do banco $(DB_NAME)..."
	docker exec $(SERVICE) mysqldump -u root -p $(DB_NAME) > backup_`date +%Y%m%d_%H%M`.sql

restore:
	@echo "📥 Restaurando backup no banco $(DB_NAME)..."
	cat $(FILE) | docker exec -i $(SERVICE) mysql -u root -p $(DB_NAME)

# --------------------------------------------
# 🧩 Utilidades
# --------------------------------------------

clean:
	@echo "🧼 Removendo volumes e dados persistidos..."
	docker compose down -v
	rm -rf ./docker/mysql/init/*.sql

port:
	@echo "🌐 MySQL disponível em: localhost:$(DB_PORT)"

help:
	@echo ""
	@echo "📘 Comandos disponíveis:"
	@echo "  make up         -> Sobe o banco de dados"
	@echo "  make down       -> Para containers"
	@echo "  make restart    -> Reinicia containers"
	@echo "  make logs       -> Mostra logs do MySQL"
	@echo "  make bash       -> Entra no terminal do container"
	@echo "  make mysql      -> Abre o MySQL CLI (root)"
	@echo "  make backup     -> Cria backup do banco ($(DB_NAME))"
	@echo "  make restore FILE=backup.sql -> Restaura backup"
	@echo "  make status     -> Mostra status dos containers"
	@echo "  make clean      -> Remove volumes/dados"
	@echo "  make port       -> Mostra porta do banco"
