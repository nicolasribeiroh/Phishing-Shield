# Phishing Shield A3

Detector de phishing em e-mails do Gmail:

- **Extensao do Chrome** (`extension/`): captura o e-mail aberto e exibe o alerta.
- **API REST em Java 11 / Spring Boot** (`backend/`): calcula a pontuacao de risco.
  O dicionario de palavras-chave fica em um banco **H2 em memoria**, carregado de
  `schema.sql` e `data.sql` a cada inicializacao (sem senha, sem instalar banco).

## Requisitos

- **JDK 11 ou superior** (com `JAVA_HOME` definido ou `javac` no PATH).
- Internet apenas na primeira execucao (o Maven Wrapper baixa o Maven e as dependencias).
- Google Chrome.

## Como rodar (Windows)

1. De um duplo clique em `backend/rodar.cmd` e aguarde a mensagem `Started PhishingShieldApplication`.
   Teste em: http://localhost:9090/api/analise/health
2. Abra `chrome://extensions`, ative o **Modo do desenvolvedor**, clique em
   **Carregar sem compactacao** e selecione a pasta `extension`.
3. Abra o Gmail e clique em um e-mail.

Em Linux/macOS: `cd backend && ./mvnw spring-boot:run`.

## Endpoints

| Metodo | Caminho | Descricao |
|---|---|---|
| GET | `/api/analise/health` | Status da API |
| POST | `/api/analise` | Analisa um e-mail (`remetente`, `assunto`, `corpo`) |
| GET | `/api/dicionario` | Lista o dicionario carregado |
| POST | `/api/dicionario/recarregar` | Recarrega o dicionario do banco |

## Dicionario de phishing

Tabelas: `indicador` (8 categorias, pesos e mensagens) e `palavra_chave`
(108 termos ativos + 40 sugeridos inativos). Para alterar termos, edite
`backend/src/main/resources/data.sql` e reinicie a API. Para testes rapidos, use o console
do H2 (http://localhost:9090/h2-console, JDBC URL `jdbc:h2:mem:phishing_shield`, usuario `sa`,
senha vazia) e chame `POST /api/dicionario/recarregar`; essas alteracoes se perdem ao reiniciar.

## Mudar porta ou endereco da API

- Porta: `server.port` em `backend/src/main/resources/application.properties` (padrao 9090).
- Se mudar a porta/host, atualize `extension/config.js` e `host_permissions` em `extension/manifest.json`.

## Classificacao

0-29 BAIXO · 30-59 MEDIO · 60-100 ALTO. A pontuacao e um indice calculado por regras,
nao uma probabilidade estatistica de fraude.
