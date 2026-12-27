# Arquitetura e fluxos

## Reserva
1. O navegador consulta `/api/public/services` e `/api/public/availability`.
2. O servidor gera slots em `America/Sao_Paulo`, verifica expediente, bloqueios e reservas existentes.
3. No envio, o backend valida novamente serviço, data, expediente e duração. A transação serializable consulta conflitos e cria cliente, registro de ciência do aviso de privacidade e agendamento confirmado.
4. O backend devolve protocolo e código aleatório de cancelamento. O cliente deve guardar ambos.
5. O painel administrativo consulta a API autenticada e atualiza a agenda em intervalos de 30 segundos.

## Segurança implementada no scaffold
- Senhas administrativas com bcrypt.
- JWT em cookie HttpOnly, SameSite Strict e Secure em produção.
- Helmet, CORS restrito, limite de requisições, validação Zod e limite do JSON.
- Código aleatório individual para cancelamento, sem expor telefone no endpoint de cancelamento.
- Verificação de conflitos no servidor e transação serializable.

## Pendências para produção
- Proteção CSRF conforme topologia final e testes de sessão.
- Testes automatizados (unitários, integração, concorrência e e2e).
- Revisão de política de logs, monitoramento, backup e resposta a incidentes.
- Revisão jurídica dos textos e do mapeamento de dados.
