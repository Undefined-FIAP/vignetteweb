# Vignette Web

Aplicação web Java com JSP, Servlet e Maven. A autenticação está simulada pelo `MockServlet`; não há banco de dados.

## Requisitos

- JDK 11 ou superior (o projeto também compila com JDKs atuais)
- Apache Maven instalado e disponível no `PATH`

## Executar no Windows

Abra um terminal nesta pasta do projeto e execute:

```powershell
mvn jetty:run
```

Na primeira execução, o Maven baixa as dependências. Quando aparecer a mensagem de que o Jetty iniciou, abra:

- Home: http://localhost:8080/
- Login: http://localhost:8080/login.jsp
- Registro: http://localhost:8080/registro.jsp

A partir da home, os links **Entrar** e **Criar conta** também levam às páginas correspondentes. Para parar o servidor, pressione `Ctrl+C` no terminal.
