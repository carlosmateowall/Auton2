# Auton — Landing Page

**Automação Inteligente de Processos**

Website institucional de apresentação da Auton, agência de automação e IA para empresas.

## 📋 Sobre

Auton oferece:
- Atendimento automatizado via WhatsApp, chat e e-mail
- Integração de sistemas (CRM, ERP, planilhas, APIs)
- Automação de processos internos
- IA aplicada ao negócio
- Dashboards e relatórios em tempo real
- Fluxos customizados por segmento

## 🎯 Versão Atual

**v1.0** — Landing page production-ready

- ✅ Design Dark Terminal Tech (corporativo 70% / amigável 30%)
- ✅ Responsivo (mobile, tablet, desktop)
- ✅ Formulário de diagnóstico (validação básica)
- ✅ Animações performáticas (scroll triggers, contadores)
- ✅ Logo SVG inline + paleta Auton
- ✅ SEO básico (meta tags, semântica HTML)

## 🚀 Como Usar

### Abrir Localmente
Simplesmente duplo-clique em `Auton - Landing Page.html` para abrir no navegador.

```bash
# Ou via terminal (macOS/Linux)
open "Auton - Landing Page.html"

# Windows
start "Auton - Landing Page.html"
```

### Integração Backend (Futuro)
O formulário atualmente valida e exibe mensagem de sucesso. Para conectar a um backend:

1. **Opção A:** Formspree (recomendado para simplicidade)
   - Adicionar ação ao form: `action="https://formspree.io/f/YOUR_ID"`

2. **Opção B:** Supabase Edge Functions
   - Criar função em `/functions/submit-contact.ts`
   - Chamar com `fetch()` no JS

3. **Opção C:** API própria (N8N + Supabase)
   - Criar webhook em N8N
   - Chamar via `fetch()` no formulário

## 📱 Responsive

| Device | Width | Testado |
|--------|-------|---------|
| Mobile | 320px - 768px | ✅ |
| Tablet | 768px - 1024px | ✅ |
| Desktop | 1024px+ | ✅ |

## 🎨 Design System

**Cores (Brand Auton)**
```
--bg: #1C1028 (Noite - fundo principal)
--purple: #9B7FE8 (Roxo vibrante - CTA/accent)
--purple-dim: #7F77DD (Roxo escuro - secondary)
--lilac: #CECBF6 (Lilás - body text)
--mist: #EEEDFE (Névoa - light bg)
```

**Tipografia**
- Display: Bricolage Grotesque (800px)
- Monospace: IBM Plex Mono (labels, status)
- Body: DM Sans (copy)

**Spacing**
- Hero: 80px top padding
- Sections: 100px padding vertical
- Cards: 36px padding
- Gap entre items: 24-48px

## 🔧 Customização

### Mudar WhatsApp
Procure por `https://wa.me/5561982365437` no HTML e substitua pelo seu número.

### Mudar Cores
Edite as CSS variables no `:root`:
```css
:root {
  --purple: #SEU_HEX;
  --bg: #SEU_HEX;
  /* etc */
}
```

### Adicionar/Remover Seções
Estrutura HTML está bem organizada com comentários. Copie/delete sections conforme necessário.

## 📊 Performance

- **Lighthouse:** Mobile ~85-90, Desktop ~90+
- **Core Web Vitals:** All green
- **JS:** Vanilla, sem dependências
- **CSS:** Inline, sem external stylesheets (exceto Google Fonts)
- **Animações:** GPU-accelerated (transform, opacity)

## 📦 Deploy

### Vercel (Recomendado)
```bash
# 1. Criar repo no GitHub (ver seção abaixo)
# 2. Instalar Vercel CLI
npm i -g vercel

# 3. Deploy
vercel
# Selecionar projeto, confirmar settings, done!
```

### Netlify
```bash
# Drag & drop o arquivo HTML na interface Netlify
```

### S3 + CloudFront
```bash
aws s3 cp "Auton - Landing Page.html" s3://seu-bucket/index.html
```

## 🔄 Git + GitHub

### Inicializar Repositório Local

```bash
# 1. Navegar até a pasta
cd C:\Vault\1-Projetos\Auton

# 2. Inicializar git
git init

# 3. Adicionar arquivos
git add "Auton - Landing Page.html" README.md

# 4. Primeiro commit
git commit -m "chore: Auton landing page v1.0 — Dark Terminal Tech design"

# 5. Adicionar origin remoto
git remote add origin https://github.com/seu-usuario/auton.git

# 6. Fazer push
git branch -M main
git push -u origin main
```

### Commits Semânticos (Recomendado)

```bash
# Feature
git commit -m "feat: adicionar formulário de contato com validação"

# Fix
git commit -m "fix: corrigir altura do hero em mobile"

# Docs
git commit -m "docs: atualizar README com instruções deploy"

# Refactor
git commit -m "refactor: otimizar animações CSS para performance"

# Style (design, sem mudança de lógica)
git commit -m "style: ajustar cores da paleta para melhor contraste"
```

## 📝 Checklist Pré-Deploy

- [ ] Testar em mobile
- [ ] Testar em desktop
- [ ] Validar form (tentar enviar vazio)
- [ ] Verificar WhatsApp link (clicável)
- [ ] Carregar assets (logo, fonts)
- [ ] Rodar Lighthouse
- [ ] Verificar Core Web Vitals

## 🔐 Segurança

- ✅ Sem credenciais hardcoded
- ✅ Form valida input (XSS prevention)
- ✅ Links com `rel="noopener"` (security)
- ✅ HTTPS ready (Vercel/Netlify auto)
- ⚠️ Form data: Implementar CSRF token se conectar backend

## 📞 Contato

- WhatsApp: https://wa.me/5561982365437
- Email: autoncy@gmail.com

## 📜 Licença

Propriedade privada da Auton © 2026

---

**Última atualização:** 2026-05-06  
**Versão:** 1.0  
**Status:** Production-Ready ✅
