# 🐬 Banco de Dados MySQL — `memorial`

&#x20;&#x20;

Ambiente de banco de dados **MySQL 8.0** containerizado com **Docker Compose**, configurado para uso com aplicações **Spring Boot + Flyway**.\
Ideal para desenvolvimento e testes locais da **API Intermunicipal** (PE Livre Acesso).

---

## ⚙️ Estrutura do Projeto

```
db-MySQL/
├── docker/
│   └── mysql/
│       └── init/           
│           └── V1__baseline.sql               # Script que cria o banco inicial ex: migration
├── docker-compose.yml                         # Orquestração Docker
├── .env                                       # Variáveis de ambiente
├── Makefile                                   # Comandos rápidos
└── README.md                                  # Este arquivo 📝
```

---

## 🚀 Subindo o Banco de Dados

### 1️⃣ Subir com Docker Compose

```bash
make up
```

ou, se preferir manualmente:

```bash
docker compose up -d
```

📦 Isso fará:

- Baixar a imagem oficial `mysql:8.0`;
- Criar o banco `memorial`;
- Aplicar charset e timezone corretos (`utf8mb4`, `America/Recife`);
- Tornar o serviço disponível na porta `3308`.

---

## 🧾 Arquivo `.env`

As variáveis de ambiente ficam centralizadas no `.env`:

```env
# =============================
# 🌍 Timezone
# =============================
TZ=America/Recife

# =============================
# 🗄️ Banco de Dados
# =============================
MYSQL_ROOT_PASSWORD=root_memorial_2026
MYSQL_DATABASE=memorial
MYSQL_USER=memorial_urs
MYSQL_PASSWORD=memorial_pwd

# =============================
# 🌐 Porta externa
# =============================
DB_PORT=3308
```

> 💡 Essas variáveis são carregadas automaticamente pelo `docker-compose.yml`.

---

## 🩺 Healthcheck

O container executa verificações automáticas de integridade:

```yaml
healthcheck:
  test: ["CMD-SHELL", "mysqladmin ping -h localhost -u root -p$$MYSQL_ROOT_PASSWORD | grep 'mysqld is alive' || exit 1"]
  interval: 10s
  timeout: 5s
  retries: 5
  start_period: 20s
```

🔍 Verifique o status:

```bash
docker ps
```

O container estará **healthy** quando estiver pronto para receber conexões.

---

## 🔄 Integração com o Spring Boot

No `application.properties` da sua aplicação:

```properties

spring.datasource.url=jdbc:mysql://${DB_HOST:localhost}:${DB_PORT:3308}/${DB_NAME:memorial}?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=America/Recife
spring.datasource.username=${DB_USERNAME:memorial_urs}
spring.datasource.password=${DB_PASSWORD:memorial_pwd}
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

spring.jpa.hibernate.ddl-auto=none
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.jdbc.time_zone=America/Recife

spring.flyway.enabled=true
spring.flyway.locations=classpath:db/migration
spring.flyway.baseline-on-migrate=true

```

Assim, o **Flyway** criará e gerenciará as tabelas conforme suas migrations SQL no projeto Java.

---

## 🧰 Makefile — Comandos Rápidos

| Comando        | Descrição                                      |
| -------------- | ---------------------------------------------- |
| `make up`      | Sobe o container MySQL                         |
| `make down`    | Para e remove o container                      |
| `make restart` | Reinicia o banco                               |
| `make logs`    | Exibe os logs em tempo real                    |
| `make bash`    | Abre terminal dentro do container              |
| `make mysql`   | Abre o CLI do MySQL                            |
| `make clean`   | Remove volumes e dados persistidos             |
| `make reset`   | Remove completamente o volume e recria o banco |

📘 Exemplo:

```bash
make mysql
```

> Acessa o banco direto via terminal.

---

## 💾 Backup e Restauração

### Criar backup:

```bash
docker exec db-mysql mysqldump -u root -p pelivreacesso > backup.sql
```

### Restaurar backup:

```bash
docker exec -i db-mysql mysql -u root -p pelivreacesso < backup.sql
```

---

## 🕒 Timezone e Localização

- Fuso horário configurado: **America/Recife**
- Charset padrão: **utf8mb4**
- Collation: **utf8mb4\_unicode\_ci**

> 🔧 Isso garante compatibilidade total com acentuação e horários locais (inclusive para timestamps automáticos do Hibernate).

---

## 🧩 Dicas Extras

✅ **Acesso via DBeaver ou IntelliJ**\
Use as credenciais do `.env`:

```
Host: localhost
Port: 3308
Database: memorial
User: memorial_urs
Password: memorial_pwd
```

✅ **Ver logs MySQL**

```bash
make logs
```

✅ **Verificar criação do banco**

```bash
docker exec -it db-mysql-memorial mysql -u memorial_urs -p -e "SHOW DATABASES;"
```

---

## 👨‍💻 Créditos e Autor

**Autor:** [Raul Michel de França](https://github.com/raul-franca)\
**E-mail** [raul.franca@sjdh.pe.gov.br](mailto:raul.franca@sjdh.pe.gov.br)\
**Projeto:**  API Memorial\
**Banco:** MySQL 8.0 — preparado para uso com Spring Boot, Flyway e Docker Compose.

---

📘 *Versão: 03/2026 — Ambiente padronizado para desenvolvimento*
