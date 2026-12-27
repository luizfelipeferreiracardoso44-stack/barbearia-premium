# Barbearia Premium — sistema de agendamento

Reconstrução full-stack do ZIP original, preservando a marca, os textos-base e as imagens fornecidas, com frontend React, API Node/Express e PostgreSQL.

## Decisões implementadas
- Agendamento confirmado automaticamente.
- Agendamento sem criar conta: cliente informa nome e WhatsApp; e-mail é opcional. Login/cadastro de conta para clientes ainda não faz parte deste primeiro scaffold.
- Um barbeiro / uma agenda.
- Cliente recebe protocolo e código individual para cancelamento.
- Painel administrativo com login, agenda, clientes, bloqueios, indicadores e configurações.
- Horário padrão: seg-sex 09h–19h, sábado 09h–17h, domingo fechado.
- Serviços iniciais preservados: Corte R$ 40/30 min; Barba R$ 30/30 min; Corte + Barba R$ 60/60 min.
- Banner inicial de cookies e páginas-base de privacidade, termos e cookies.
- Lembrete de e-mail 24 horas antes quando SMTP estiver configurado e o cliente informar e-mail.

Veja também [`INICIAR-NO-WINDOWS.md`](./INICIAR-NO-WINDOWS.md) para o passo a passo no VS Code.

## Requisitos
Node.js 20+, npm 10+ e PostgreSQL 14+.

## Configuração
1. Instale PostgreSQL e crie um banco chamado `barbearia_premium`.
2. Copie `backend/.env.example` para `backend/.env` e configure `DATABASE_URL`, `JWT_SECRET` (segredo aleatório forte) e credenciais administrativas fortes.
3. Na raiz: `npm install`.
4. `npm run db:generate -w backend`.
5. `npm run db:migrate -w backend -- --name init`.
6. (Opcional, recomendado) Execute uma vez `psql -d barbearia_premium -f backend/prisma/migration.sql` para adicionar restrições de integridade no PostgreSQL.
7. `npm run db:seed -w backend`.
8. `npm run dev`.
9. Frontend: http://localhost:5173. API: http://localhost:3333/api/health.

Para acessar o painel, use o e-mail e a senha configurados em `backend/.env`. Não existe senha padrão embutida no código.

## Observações importantes antes de produção
- A aplicação é uma base funcional de desenvolvimento, não uma certificação jurídica nem uma implantação pronta para receber dados reais.
- Configure HTTPS, domínio, backups criptografados, monitoramento, política de retenção, e-mail de privacidade, identificação do controlador e fornecedores contratados.
- Revise os documentos em `frontend/public/*.html`, substitua todos os campos [PREENCHER] e valide regras reais com profissional jurídico.
- O banner atual oferece apenas uma escolha inicial entre cookies essenciais e aceitar todos; ainda não há cookies opcionais ou plataforma granular de gestão de consentimento. Não adicione analytics/marketing até implementar consentimento granular e bloqueio prévio, registrando versão, finalidade, data e escolha.
- A API usa sessão em cookie HttpOnly, SameSite Strict, Helmet, CORS restrito e rate limit. Antes da publicação, acrescente proteção CSRF adequada ao fluxo adotado, logs de auditoria, política de expiração/retenção e testes de segurança.
- O cancelamento online usa um código aleatório exibido uma única vez ao cliente; instrua o cliente a guardá-lo. O painel atualiza automaticamente a cada 30 segundos. Lembretes por e-mail 24 horas antes dependem de SMTP configurado e de endereço de e-mail informado. Não registre o código em analytics ou logs.
- A rotina de disponibilidade considera o fuso de São Paulo e a grade de 30 minutos. Teste feriados, horário de verão histórico, datas-limite, alterações de expediente e concorrência antes de produção.
- Relatório financeiro contabiliza somente atendimentos marcados como concluídos, pelo preço atual do serviço. Para contabilidade real, registre o preço histórico no agendamento e pagamentos/estornos separadamente.
- Lembretes automáticos por e-mail possuem worker básico e dependem de SMTP; lembretes por WhatsApp não estão ativos e exigem WhatsApp Business Platform, credenciais, templates e configuração. O link de ajuda abre conversa manual.

## Estrutura
- `frontend/`: site público e painel administrativo.
- `backend/`: API REST, autenticação, regras de agenda e Prisma.
- `docs/`: checklist de implantação e privacidade.
