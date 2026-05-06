# Setup Git & Push para GitHub

Instruções passo-a-passo para fazer push do projeto Auton para GitHub.

## 📋 Pré-requisitos

- Git instalado ([git-scm.com](https://git-scm.com))
- Conta GitHub ([github.com](https://github.com))
- Acesso terminal/PowerShell

## 🚀 Passo 1: Criar Repositório no GitHub

1. Acesse [github.com/new](https://github.com/new)
2. **Repository name:** `auton`
3. **Description:** `Auton - Landing Page | Automação Inteligente de Processos`
4. **Public** (para fácil acesso)
5. **Não marque** "Initialize this repository with" (vamos fazer manualmente)
6. Clique **Create Repository**
7. Copie a URL: `https://github.com/seu-usuario/auton.git`

## 🔧 Passo 2: Configurar Git Localmente

### Windows (PowerShell)
```powershell
# Navegar até a pasta do projeto
cd "C:\Vault\1-Projetos\Auton"

# Verificar se já tem git
git --version

# Configurar nome e email (primeira vez)
git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"

# Inicializar repositório
git init

# Adicionar todos os arquivos
git add .

# Primeiro commit
git commit -m "chore: Auton landing page v1.0 - Dark Terminal Tech design"

# Adicionar remote (substituir URL pela sua)
git remote add origin https://github.com/seu-usuario/auton.git

# Renomear branch para main
git branch -M main

# Fazer push
git push -u origin main
```

### macOS/Linux
```bash
cd ~/Vault/1-Projetos/Auton

git config --global user.name "Seu Nome"
git config --global user.email "seu@email.com"

git init
git add .
git commit -m "chore: Auton landing page v1.0 - Dark Terminal Tech design"
git remote add origin https://github.com/seu-usuario/auton.git
git branch -M main
git push -u origin main
```

## ✅ Pronto!

Se não teve erros, seu projeto está no GitHub. Verifique em:
```
https://github.com/seu-usuario/auton
```

## 🔄 Próximos Commits

Depois do primeiro push, use:

```bash
# Fazer mudanças no arquivo
# Depois:

git add "Auton - Landing Page.html"
git commit -m "feat: adicionar nova seção de testimonials"
git push
```

## 🐛 Troubleshooting

### "fatal: not a git repository"
```bash
# Você deve estar na pasta do projeto
cd C:\Vault\1-Projetos\Auton
git status  # Deve mostrar o status do repositório
```

### "Permission denied (publickey)"
- Você precisa configurar SSH key do GitHub
- [Guia oficial](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- Ou use HTTPS em vez de SSH (mais simples)

### "The remote origin already exists"
```bash
git remote remove origin
git remote add origin https://github.com/seu-usuario/auton.git
```

### "Everything up-to-date"
Significa que não há mudanças novas. Edite o arquivo, depois:
```bash
git add .
git commit -m "feat: sua mudança"
git push
```

## 📌 Commits Recomendados (Semânticos)

```bash
# Feature nova
git commit -m "feat: adicionar seção de pricing"

# Bug fix
git commit -m "fix: corrigir responsividade em iPhone 12"

# Documentação
git commit -m "docs: atualizar README com instruções deploy"

# Estilo/Design
git commit -m "style: ajustar padding dos cards"

# Refactor
git commit -m "refactor: otimizar animações CSS"

# Deploy
git commit -m "deploy: preparar para produção em Vercel"
```

## 🎯 Próximos Passos

1. ✅ Push para GitHub (este guia)
2. Deploy em Vercel: `vercel`
3. Configurar domínio: `auton.com.br` ou seu domínio
4. Conectar formulário a backend (Formspree / Supabase / N8N)

---

**Dúvidas?** Consulte:
- [GitHub Docs](https://docs.github.com)
- [Git Official](https://git-scm.com/doc)
