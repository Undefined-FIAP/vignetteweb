# Vignette

**Site:** [vignette.company](https://vignette.company)

Aplicação Java com Servlet e JSP, empacotada como WAR. Para desenvolvimento local, o projeto usa o Jetty Maven Plugin.

## Comece por aqui

Você precisa de **JDK 11 ou superior** e **Maven 3** no `PATH`. Confira com `java -version` e `mvn -version`. O projeto compila para Java 8, mas a execução com as dependências atuais requer JDK 11+.

O modo `mock` já vem selecionado em `.env.example` e permite experimentar cadastro e login sem uma conta AWS.

### Windows (PowerShell)

```powershell
Copy-Item .env.example .env
.\run-local.ps1
```

### macOS/Linux

```sh
cp .env.example .env
sh ./run-local.sh
```

Abra <http://localhost:8080/>, cadastre uma conta e faça login. Para parar o Jetty, pressione `Ctrl+C`.

> **Dica:** os scripts carregam o `.env` ao iniciar o processo e executam `mvn jetty:run`. Reinicie o servidor após alterar o arquivo. Na primeira execução, o Maven precisa de acesso à rede para baixar as dependências.

## Modos da aplicação

| Modo | Cadastro e login | Catálogo da Home | Imagens dos vinhos |
| --- | --- | --- | --- |
| `mock` | Em memória; contas somem ao reiniciar | Três vinhos de exemplo | Arquivos locais |
| `aws` | Amazon Cognito User Pool | PostgreSQL no Amazon RDS | URLs HTTPS gravadas no banco, carregadas pelo navegador |

`APP_MODE` é obrigatório. Se um serviço AWS falhar, a aplicação não muda automaticamente para `mock`.

## Configure o `.env`

Copie `.env.example` para `.env` antes de iniciar a aplicação. Este exemplo mostra as variáveis disponíveis:

```dotenv
APP_MODE=mock
AWS_REGION=sa-east-1
COGNITO_APP_CLIENT_ID=
COGNITO_APP_CLIENT_SECRET=

DB_HOST=
DB_PORT=5432
DB_NAME=vignette
DB_USER=
DB_PASSWORD=
DB_SSL_ROOT_CERT=
```

- Para testar localmente, mantenha `APP_MODE=mock`; as demais credenciais podem ficar vazias.
- Para usar AWS, mude para `APP_MODE=aws` e preencha `AWS_REGION`, `COGNITO_APP_CLIENT_ID`, `COGNITO_APP_CLIENT_SECRET`, `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASSWORD`.
- Não versione o `.env`: ele pode conter a senha do banco e o segredo do cliente Cognito.

Use uma variável por linha no formato `NOME=valor`, sem aspas, comandos de shell ou espaços em torno do nome. Linhas vazias e linhas iniciadas por `#` são ignoradas; outros sinais de `=` fazem parte do valor.

Se iniciar com `mvn jetty:run` diretamente ou pela IDE, configure as variáveis no ambiente do processo. Java e Maven não leem `.env` automaticamente.

## Use os serviços AWS

### 1. Configure Cognito e RDS

- O cliente Cognito precisa permitir autocadastro e o fluxo `USER_PASSWORD_AUTH`. O usuário deve poder confirmar o cadastro por e-mail. O segredo do cliente permanece no servidor.
- O RDS precisa estar acessível pela rede em que a aplicação roda. A conexão PostgreSQL usa `DB_USER` e `DB_PASSWORD`, não credenciais AWS.

### 2. Prepare o banco e as imagens

1. Execute `db/schema.sql` **uma vez** no banco escolhido.
2. Em um banco novo, execute `db/link-images.sql` depois de `db/schema.sql`. Se a tabela `wines` já existir, execute `db/link-images.sql` para adicionar `image_url` e preencher as URLs dos três exemplos.
3. Antes de executar `db/link-images.sql`, substitua as URLs do bucket de exemplo pelas URLs HTTPS dos objetos da sua conta.

A aplicação não envia arquivos ao S3: ela apenas mostra as URLs armazenadas em `wines.image_url`.

### 3. Valide a conexão TLS

Defina `DB_SSL_ROOT_CERT` com o caminho absoluto do bundle CA do RDS. Assim, o JDBC usa `sslmode=verify-full` e valida o certificado e o hostname. Use em `DB_HOST` o endpoint DNS do RDS correspondente ao certificado.

Sem esse arquivo, o JDBC usa `sslmode=require`: a conexão é cifrada, mas a identidade do servidor não é validada. Configure o certificado para conexões AWS fora de ambiente de teste.

## Gere o WAR

```sh
mvn package
```

O arquivo gerado fica em `target/vignetteweb.war`. Para implantá-lo fora do Jetty Maven Plugin, use um contêiner compatível com `javax.servlet` 3.1 e forneça as mesmas variáveis de ambiente. `jetty:run` é o fluxo de desenvolvimento local.

## Funcionalidades em demonstração

- Adega, Comunidade, carrinho e parte do conteúdo visual são demonstrações estáticas.
- O campo **Nome** do cadastro ainda não é enviado ao Cognito.
- A busca da Home ainda não filtra o catálogo.
