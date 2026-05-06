---
tipo: projeto
nome: Auton
area: Trabalho & Carreira
status: ativo
prioridade: alta
data_inicio: 2026-04-18
data_limite: 
tags: [automacao, startup, empresa, externo, ia, clinicas]
atualizado: 2026-04-28
---

# 🤖 Auton — Empresa de Automações com IA

## Visão
Empresa de automações inteligentes focada no **nicho de clínicas**, entregando fluxos automatizados de atendimento, agendamento e follow-up via WhatsApp usando IA.

## Sócio
[[2-Pessoas/Pedro Henrique]] (PH) — Co-fundador

---

## 🛠️ Stack Técnica — DEFINITIVA

| Ferramenta | Papel | Status |
|---|---|---|
| **N8N** | Orquestração de fluxos e automações | ✅ funcionando |
| **Claude AI** | Cérebro — processamento de linguagem, respostas inteligentes | ✅ Claude API (Anthropic) |
| **Supabase** | Backend, banco de dados (PostgreSQL) e autenticação | ✅ funcionando |
| **WAHA (WhatsApp API)** | Canal de comunicação com pacientes | ✅ VPS próprio (Railway) |

> [!info] Arquitetura geral
> WAHA recebe mensagem do WhatsApp → N8N orquestra o fluxo → Claude processa e gera resposta → Supabase armazena dados → WAHA envia resposta ao paciente.

---

## 🎯 Nicho: Clínicas

Clínicas médicas, odontológicas, estéticas e afins.

**Por que clínicas?**
- Mercado grande e pulverizado no Brasil
- Dor clara: processos manuais (agendamento, confirmações, cobranças)
- Ticket médio viável para serviços de automação
- Recorrência natural (manutenção dos fluxos mensal)

---

## 💡 Serviços a Oferecer

- [ ] Automação de agendamentos via WhatsApp (com integração a agenda)
- [ ] Fluxo de confirmação e cancelamento de consultas
- [ ] Follow-up pós-consulta automatizado
- [ ] Reativação de pacientes inativos
- [ ] Respostas automáticas a dúvidas frequentes (FAQ inteligente)
- [ ] Relatórios e dashboards de atendimento (Power BI)

---

## 🚀 Próximas Ações

> [!todo] Sprint 1 — Infraestrutura ✅ CONCLUÍDA
> - [x] WAHA deployado — migrado Render → Railway (limitação de RAM no Render) ✅
> - [x] Variáveis de ambiente configuradas ✅
> - [x] Número WhatsApp conectado via QR Code ✅
> - [x] N8N configurado + webhook ativo ✅
> - [x] Projeto Supabase Auton criado + migrations rodadas ✅

> [!todo] Sprint 2 — Fluxo básico ✅ CONCLUÍDA
> - [x] Workflow Atendimento Principal (26 nós) — ponta-a-ponta ✅
> - [x] Workflow Confirmação D-1 (lembrete diário às 17h) ✅
> - [x] Workflow Lista de Espera ✅
> - [x] Supabase integrado e respondendo ✅
> - [x] Claude API (Anthropic) conectado ✅

> [!todo] Sprint 3 — Polimento e piloto (agora)
> - [x] Workflow agente clínica odontológica (Sofia) montado por Lucas — bugs corrigidos, Gemini integrado ✅
> - [ ] Subir Redis na VPS Hetzner via Docker (comando pronto)
> - [ ] Ativar bloco Buffer Redis no workflow após Redis no ar
> - [ ] Configurar node "Enviar texto" (Evolution API) com instância e número
> - [ ] Ativar MCP Agendamento + Google Calendar após configurar credenciais
> - [ ] Testar fluxo completo ponta-a-ponta com número real
> - [ ] Refinar system prompt do Claude com casos edge
> - [ ] Prospectar primeira clínica piloto (case gratuito 30 dias) — Clínica Olimphia como possível candidata
> - [ ] Criar deck simples de apresentação
> - [ ] Investigar planilha "Satisfactory" do PH — entender se é dado real de clínica ortopédica

> [!faq]- Pendências estratégicas (próximas conversas)
> - Definir modelo de precificação: setup + mensalidade recorrente
> - Decidir estrutura jurídica (MEI ou Ltda?)
> - Fechar divisão de papéis Carlos vs PH no comercial
> - Definir e-mail e domínio da empresa (ver identidade visual)

---

## ✅ Tarefas Concluídas

- [x] Nicho definido: clínicas
- [x] Parceria firmada com PH
- [x] Stack técnica definida: N8N + Claude + Supabase + WAHA
- [x] Projeto registrado no vault
- [x] Fluxo completo de atendimento mapeado
- [x] MVP definido: Agendamento + Confirmação via WhatsApp
- [x] Arquitetura técnica detalhada (tabelas Supabase, workflow N8N, system prompt Claude)
- [x] VPS assinado + WAHA + N8N funcionando (Railway)
- [x] 3 workflows N8N prontos (Atendimento Principal, Confirmação D-1, Lista de Espera)
- [x] Identidade visual criada (logo, paleta, tipografia, brand book)

---

## 💰 Modelo de Negócio (Rascunho)

| Componente | Ideia |
|---|---|
| Setup inicial | Cobrança única pelo desenvolvimento do fluxo |
| Mensalidade | Manutenção + suporte + evolução dos fluxos |
| Expansão | Adicionar módulos (relatórios, integrações, novos fluxos) |

---

## 📋 Divisão de Responsabilidades

| Área | Responsável |
|---|---|
| Desenvolvimento e automações | Carlos + PH |
| Comercial / prospecção | A definir |
| Design dos fluxos | Carlos |

---

## 📅 Registro de Progresso

| Data | Update |
|---|---|
| 2026-04-18 | Nicho de clínicas definido · Projeto registrado no vault |
| 2026-04-19 | Stack definitiva confirmada (N8N + Claude + Supabase + WAHA) · Próximas ações mapeadas · Pronto para iniciar desenvolvimento |
| 2026-04-19 | MVP definido: Agendamento + Confirmação via WhatsApp · Arquitetura técnica completa documentada · Setup: WAHA (Hetzner VPS) + N8N Cloud · Nota técnica criada → [[Auton - MVP e Fluxo Técnico]] |
| 2026-04-20 | Sprint 1 entregue: docker-compose WAHA ✅ · migrations SQL Supabase ✅ · workflow N8N (JSON importável) ✅ · system prompt Claude v1.0 ✅ · pronto para subir infra |
| 2026-04-20 | Supabase Auton criado (projeto separado, sa-east-1) · 5 tabelas + triggers + RLS ✅ · 1 clínica piloto + 190 slots gerados · URL: vmtlezhtxueeogudmdnb.supabase.co |
| 2026-04-20 | N8N workflow importado e configurado (Render) · Supabase credential OK · Webhook → Parse → Supabase testados e funcionando · Migrado de Claude API para Gemini API (gratuito) |
| 2026-04-20 | **Fluxo IA completo e funcional** ✅ · Gemini `gemini-flash-lite-latest` respondendo corretamente · Supabase gravando estado das conversas · Nós upsert corrigidos (HTTP Request direto na REST API) · Fluxo ponta-a-ponta testado — único bloqueio: VPS Hetzner + WAHA |
| 2026-04-20 | WAHA deployado no Render (srv-d7j6qtpo3t8c73ed3f7g) · Container rodando · Pendente: configurar env vars + Persistent Disk + conectar WhatsApp via QR Code · Plano migrado de Hetzner para Render |
| 2026-04-22 | PH criou planilha de agendamentos ("Satisfactory") no Google Drive compartilhada com Carlos — contém dados reais de clínica ortopédica (João Silva + Mateo/tornozelo) · Indício de primeiro teste com dados reais de clínica piloto |
| 2026-04-24 | WAHA migrado Render → Railway (limitação de RAM no Render) · PH atualizou os 3 workflows com novo endpoint · Commit: `7d72097` |
| 2026-04-27 | VPS assinado e em produção · WAHA + N8N funcionando ✅ · 3 workflows completos incorporados ao vault · Identidade visual organizada · Sprint 3 iniciada: foco em testes, piloto e comercial |
| 2026-04-28 | Lucas desenvolveu workflow agente Sofia (clínica odontológica) · Bugs corrigidos (referências Webhook EVO → WAHA Trigger) · OpenAI substituido por Gemini 2.0 Flash Lite (AI Studio) · Redis planejado para VPS Hetzner · JSON salvo em [[Auton/agente para clinica - corrigido.json]] |
| 2026-04-29 | Visão expandida: Auton atende qualquer ramo (não só clínicas) · Landing page HTML criada com identidade visual completa · Tagline definida: "Seu negócio no piloto automático." · Arquivo: [[Auton/auton-site.html]] |

---

## 🔗 Recursos Relevantes

- [[2-Pessoas/Pedro Henrique]] — Co-fundador
- [[2-Areas/Trabalho & Carreira]] — Contexto profissional
- [[Auton/Auton - MVP e Fluxo Técnico]] — Fluxo, MVP e arquitetura técnica detalhada
- [[Auton/Auton - System Prompt Claude]] — System prompt v1.0 completo com edge cases
- [[Auton/Auton - migrations.sql]] — SQL completo Supabase (tabelas + seed + RLS)
- [[Auton/Auton — Atendimento Principal.json]] — Workflow principal N8N (26 nós)
- [[Auton/Auton — Confirmação D-1.json]] — Workflow lembretes D-1 (9 nós)
- [[Auton/Auton — Lista de Espera.json]] — Workflow lista de espera (11 nós)
- [[Auton/Identidade Visual/Auton - Identidade Visual]] — Logo, paleta, tipografia
- [[99-Anexos/Auton/auton_logo_500x500.png|Logo Auton 500x500]] — Foto de perfil WhatsApp/Gmail
