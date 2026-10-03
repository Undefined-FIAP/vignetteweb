# Vignette

Aplicação Java com Servlet e JSP, empacotada como WAR. O Jetty Maven Plugin executa o projeto localmente. Há dois modos:

| Modo | Cadastro e login | Catálogo da Home | Imagens dos vinhos |
| --- | --- | --- | --- |
| `mock` | Em memória; contas somem ao reiniciar | Três vinhos de exemplo | Arquivos locais |
| `aws` | Amazon Cognito User Pool | PostgreSQL no Amazon RDS | URLs HTTPS gravadas no banco, carregadas pelo navegador |

Adega, Comunidade, carrinho e parte do conteúdo visual são demonstrações estáticas. O campo **Nome** do cadastro ainda não é enviado ao Cognito. A busca da Home também não filtra o catálogo.

## Requisitos e execução local

- JDK **11 ou superior** e Maven 3 no `PATH` (`java -version` e `mvn -version`). O projeto compila para Java 8, mas a execução com as dependências atuais deve usar JDK 11+.
- Acesso à rede na primeira compilação para baixar dependências Maven. O modo `aws` também precisa alcançar Cognito e o endpoint privado ou público do RDS, conforme a rede configurada.

Copie `.env.example` para `.env`. Ele começa em `APP_MODE=mock`, suficiente para experimentar o fluxo sem uma conta AWS. Não versione o `.env`: ele pode conter senha do banco e segredo do cliente Cognito.

**Windows (PowerShell):**

```powershell
Copy-Item .env.example .env
.\run-local.ps1
```

**macOS/Linux (shell POSIX):**

```sh
cp .env.example .env
sh ./run-local.sh
```

Abra <http://localhost:8080/>. Cadastre uma conta e faça login. Em `mock`, a conta fica apenas na memória. Pare o Jetty com `Ctrl+C`. Os scripts carregam `.env` apenas no processo iniciado e chamam `mvn jetty:run`; após mudar o arquivo, reinicie o servidor. O script PowerShell é um atalho de desenvolvimento para Windows ou ambientes com PowerShell instalado. O script `.sh` cobre macOS/Linux. Ambos exigem Maven instalado; [Maven Wrapper](https://maven.apache.org/tools/wrapper/) seria o próximo passo caso o projeto queira fixar e baixar automaticamente uma versão do Maven.

O formato aceito pelos scripts é uma variável por linha, `NOME=valor`, sem aspas, comandos de shell ou espaços em torno do nome. Linhas vazias e linhas começando com `#` são ignoradas. Um `=` adicional faz parte do valor. Se executar `mvn jetty:run` diretamente ou iniciar pela IDE, configure as variáveis no ambiente do processo: Java e Maven não leem `.env` automaticamente. `APP_MODE` é obrigatório e não há troca automática de `aws` para `mock` quando um serviço falha.

## Conexão AWS

Configure `APP_MODE=aws` no `.env` e preencha `AWS_REGION`, `COGNITO_APP_CLIENT_ID`, `COGNITO_APP_CLIENT_SECRET`, `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASSWORD`. O cliente Cognito precisa permitir autocadastro e o fluxo `USER_PASSWORD_AUTH`; o usuário precisa poder confirmar o cadastro por e-mail. O segredo do cliente permanece no servidor. A conexão com o RDS usa usuário e senha PostgreSQL, não credenciais AWS.

Execute `db/schema.sql` **uma vez** no banco escolhido. Para um banco com a tabela `wines` já existente, execute `db/link-images.sql` para adicionar `image_url` e preencher as URLs dos três exemplos. Em banco novo, execute `schema.sql` e depois `link-images.sql`. O arquivo `link-images.sql` contém URLs de um bucket específico; troque-as pelas URLs HTTPS dos objetos da sua conta antes de executá-lo. O app não envia arquivos ao S3: ele apenas apresenta as URLs gravadas em `wines.image_url`.

Com `DB_SSL_ROOT_CERT` preenchido com o caminho absoluto do bundle CA do RDS, o JDBC usa `sslmode=verify-full` e valida certificado e hostname. Sem esse arquivo, usa `sslmode=require`, que cifra a conexão mas não valida a identidade do servidor. Para uma conexão AWS fora de ambiente de teste, configure o certificado. O `DB_HOST` deve ser o endpoint DNS do RDS correspondente ao certificado.

## Verificação

```sh
mvn package
```

O comando gera `target/vignetteweb.war`. O WAR usa `javax.servlet` 3.1; para implantá-lo fora do Jetty Maven Plugin, escolha um contêiner compatível com `javax.servlet` e forneça as mesmas variáveis de ambiente. `jetty:run` é o fluxo de desenvolvimento, não um procedimento de implantação cloud.
