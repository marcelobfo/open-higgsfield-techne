# Open Higgsfield — instalação Techne

Wrapper de deploy do repositório `wide-trace/open-higgsfield`, fixado no commit `b16a0efe4d7e2707b56f8ccb02387fd2a9d2eddf`, com login na frente e upload local em volume.

- Domínio: https://higgsfield.technedigital.com.br
- Porta interna: 3000
- Volume: `/data` (uploads em `/data/uploads`)
- Variáveis obrigatórias no Easypanel: `ADMIN_USER`, `ADMIN_PASSWORD`, `SESSION_SECRET`
- API pré-configurada: `HF_API_BASE_URL=https://api.higgsfield.ai`
- A chave Higgsfield `id:secret` é colada pelo usuário na interface; geração é paga por uso.
- Vercel Blob não é usado.
