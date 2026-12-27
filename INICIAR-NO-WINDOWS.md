# Como iniciar no Windows (VS Code)

1. Instale Node.js 20 LTS e PostgreSQL.
2. Extraia `barbearia-premium-sistema.zip` para uma pasta sem acentos ou espaços, por exemplo `C:\Projetos\barbearia-premium`.
3. Abra essa pasta no VS Code.
4. No terminal PowerShell, execute:

```powershell
Copy-Item backend/.env.example backend/.env
```

5. Abra `backend/.env` e altere `DATABASE_URL`, `JWT_SECRET`, `ADMIN_EMAIL` e `ADMIN_PASSWORD`. Use uma senha longa e exclusiva. Não envie o `.env` para o GitHub.
6. Crie o banco PostgreSQL `barbearia_premium`.
7. No terminal, na pasta raiz do projeto:

```powershell
npm install
npm run db:generate -w backend
npm run db:migrate -w backend -- --name init
npm run db:seed -w backend
npm run dev
```

8. Acesse `http://localhost:5173`.
9. Para o painel, clique em “Acesso do barbeiro” no rodapé e entre com as credenciais que colocou no `.env`.

Se o PostgreSQL estiver configurado com usuário/senha diferentes, ajuste a URL `DATABASE_URL`. A URL segue o formato `postgresql://USUARIO:SENHA@localhost:5432/barbearia_premium?schema=public`.
