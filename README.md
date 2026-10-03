# Vignette

Projeto em Java, Servlet e JSP. Em `APP_MODE=aws`, cadastro e login usam Cognito; a lista de vinhos da Home vem do PostgreSQL no RDS, que guarda as URLs públicas das imagens. O navegador carrega as imagens diretamente do S3. As páginas **Adega** e **Comunidade**, o carrinho e outros conteúdos de apresentação continuam estáticos.

## Primeira execução

1. Instale **JDK 11+** e **Maven**.
2. Copie `.env.example` para `.env` e escolha `APP_MODE=aws`. Preencha região, cliente Cognito e RDS. O `.env` é ignorado pelo Git.
3. No PostgreSQL indicado por `DB_NAME`, execute [`db/schema.sql`](db/schema.sql) para criar a tabela e os três vinhos de exemplo. Depois execute [`db/link-images.sql`](db/link-images.sql) para adicionar `image_url` a bancos já existentes e gravar as três URLs públicas. Não é necessário executar `schema.sql` novamente se a tabela já existe.
4. Confira se as URLs das imagens abrem sem login no navegador. O [guia AWS](docs/aws-setup.md) descreve o bucket público.
5. Na raiz do projeto, execute:

   ```powershell
   .\run-local.ps1
   ```

Abra [http://localhost:8080/](http://localhost:8080/). Crie uma conta, confirme o código enviado por e-mail e entre. O script carrega o `.env` para o processo do Jetty; depois de alterar uma variável, reinicie o servidor. Use `Ctrl+C` para parar.

Ao iniciar, o script mostra `APP_MODE=aws` ou `APP_MODE=mock`. Se iniciar com `mvn jetty:run` diretamente ou pela IDE, configure `APP_MODE` e as demais variáveis no ambiente do processo: o Java não lê `.env` por conta própria. Sem `APP_MODE`, a aplicação agora falha na inicialização em vez de escolher o modo local silenciosamente. No modo `mock`, as contas existem somente até o servidor parar. No modo `aws`, ficam no grupo de usuários do Cognito e devem continuar disponíveis após reiniciar.

O cadastro consulta se o Cognito já confirmou a conta. Se ainda estiver pendente, a tela de código aparece; contas confirmadas automaticamente seguem direto para o login. Para dispensar a confirmação no Cognito, é preciso configurar a confirmação automática no grupo de usuários, por exemplo com um gatilho Lambda de pré-cadastro. Remover apenas a página de confirmação deixaria as contas pendentes sem acesso.

Se o cadastro falhar no Cognito, veja a mensagem específica na página e a linha `Falha no cadastro Cognito` no terminal do servidor. Ela mostra o código da AWS e o `requestId` para localizar a falha sem expor o segredo do cliente ao visitante. Antes de abrir o cadastro ao público, confira no console do grupo de usuários se a **inscrição pelos próprios usuários** está habilitada, se **somente e-mail** é obrigatório e se o ID e o segredo no `.env` pertencem ao mesmo cliente na região escolhida.

O formulário de cadastro mantém o campo **Nome** para a interface, mas por enquanto só e-mail e senha são enviados ao Cognito. Na navegação, **Coleções** abre o catálogo da Home; **Adega** e **Comunidade** são páginas de demonstração.

## Sem AWS

Para experimentar localmente, use `APP_MODE=mock` no `.env`. Cadastro e login ficam somente na memória, e o catálogo mostra três exemplos. **Em `APP_MODE=aws`, não há fallback para esses dados mock:** erro no RDS aparece como indisponibilidade do catálogo. Uma URL de imagem inacessível afeta somente a imagem correspondente.
