---
tipo: projeto
nome: Auton - MVP e Fluxo Técnico
area: Trabalho & Carreira
status: ativo
prioridade: alta
data_inicio: 2026-04-19
tags: [automacao, mvp, tecnico, clinicas, n8n, whatsapp, claude, supabase]
---

# 🏗️ Auton — MVP e Fluxo Técnico

> [!info] Sobre este documento
> Detalha o fluxo completo de atendimento de uma clínica, o MVP escolhido e a arquitetura técnica N8N + WAHA + Claude + Supabase. Base para o desenvolvimento da primeira entrega.

---

## 🗺️ Fluxo Completo de Atendimento de uma Clínica Típica

O mapa abaixo cobre todos os pontos de contato de uma clínica — do primeiro contato ao pós-consulta. É aqui que a automação vai atuar.

```mermaid
flowchart TD
    A([📱 Paciente manda mensagem no WhatsApp]) --> B{Novo ou recorrente?}
    B -->|Novo| C[Coletar nome, telefone, tipo de serviço]
    B -->|Recorrente| D[Buscar histórico no banco]
    C --> E[Mostrar serviços disponíveis]
    D --> E
    E --> F[Mostrar horários disponíveis]
    F --> G[Paciente escolhe data e hora]
    G --> H[Confirmar agendamento]
    H --> I[(Salvar no Supabase)]
    I --> J[✅ Confirmação enviada ao paciente]
    J --> K[⏰ Lembrete 24h antes]
    K --> L{Paciente confirma?}
    L -->|Sim| M[🟢 Consulta mantida]
    L -->|Não / Sem resposta| N[🔴 Slot liberado + oferecer novo horário]
    M --> O[🌅 Lembrete no dia — chegue 15 min antes]
    O --> P[Consulta realizada]
    P --> Q[📋 Pesquisa de satisfação — 2h depois]
    Q --> R{Retorno necessário?}
    R -->|Sim| S[Oferecer agendamento de retorno]
    R -->|Não| T[Encerrar ciclo]
    S --> F
    T --> U[🔄 Reativação em 90 dias se sem novo agendamento]
    U --> A
```

### Pontos de Dor que a Automação Resolve

| Problema atual | Como a automação resolve |
|---|---|
| Recepcionista gasta 30–60 min/dia agendando via WhatsApp manual | Bot atende 24/7, agenda instantaneamente |
| Alto índice de no-show (10–30% das clínicas) | Lembrete automático 24h antes + confirmação obrigatória |
| Pacientes somem após a consulta | Follow-up automatizado e reativação em 90 dias |
| Atendimento fora do horário comercial sem resposta | Bot responde a qualquer hora |
| Dados de pacientes em papel ou planilha descentralizada | Tudo centralizado no Supabase |

---

## 🎯 MVP — O que entregar primeiro

> [!important] Decisão de MVP
> **Agendamento + Confirmação automática via WhatsApp.**
> É a dor mais clara, mais mensurável e mais fácil de vender para uma clínica.

### Por que este MVP?

- **ROI imediato e visível:** clínica vê menos no-shows e recepcionista liberada já na primeira semana
- **Simples de demonstrar:** dá pra fazer uma demo ao vivo em 5 minutos
- **Menor complexidade técnica:** não depende de integração com sistema de gestão — usamos o próprio Supabase como agenda
- **Porta de entrada:** uma vez dentro da clínica, vender módulos adicionais é muito mais fácil

### Escopo do MVP (v1.0)

- [x] Receber mensagem do paciente via WhatsApp (WAHA)
- [ ] Identificar se é novo paciente ou recorrente (Supabase)
- [ ] Perguntar tipo de serviço desejado
- [ ] Mostrar os próximos 5 horários disponíveis
- [ ] Paciente escolhe horário por número (ex: "1", "2"...)
- [ ] Confirmar agendamento e salvar no Supabase
- [ ] Enviar mensagem de confirmação com resumo
- [ ] Enviar lembrete automático 24h antes (N8N scheduled trigger)
- [ ] Paciente responde "SIM" ou "NÃO" para confirmar
- [ ] Liberar slot automaticamente se cancelado

### Fora do MVP v1.0 (para versões futuras)

- Integração com Google Calendar ou sistemas como Simples Dental, Doctoralia
- Pesquisa de satisfação pós-consulta
- Reativação automática de pacientes inativos
- Dashboard de relatórios (Power BI)
- Múltiplas clínicas no mesmo sistema (multi-tenant)
- Pagamento antecipado

---

## 🛠️ Arquitetura Técnica

### Visão Geral

```
Paciente
   │
   ▼ WhatsApp
┌──────────┐
│  WAHA    │ ← autohosted num VPS (Docker)
└────┬─────┘
     │ Webhook POST
     ▼
┌──────────┐        ┌─────────────┐
│   N8N    │◄──────►│  Supabase   │
│  (cloud) │        │ (PostgreSQL) │
└────┬─────┘        └─────────────┘
     │ API call
     ▼
┌──────────┐
│  Claude  │ ← Anthropic API
│  (API)   │
└──────────┘
     │ Resposta estruturada (JSON)
     ▼
   N8N processa → HTTP POST para WAHA → WhatsApp → Paciente
```

### Ferramentas e Decisões de Setup

| Ferramenta | Setup escolhido | Motivo |
|---|---|---|
| **WAHA** | VPS próprio via Railway ✅ | Render tinha limitação de RAM — migrado para Railway |
| **N8N** | Cloud n8n.io ✅ | Funcionando com webhook ativo |
| **Claude** | API Anthropic (pay-per-use) ✅ | Retornou ao Claude API (substituiu Gemini) |
| **Supabase** | Free tier → Pro quando escalar ✅ | Free aguenta bem o MVP |

> [!tip] Infraestrutura atual — status 2026-04-27
> WAHA + N8N funcionando em produção. VPS assinado e ativo (Railway).
> Gemini foi teste temporário — stack voltou para Claude API conforme decisão original.

---

## 🗄️ Banco de Dados — Supabase

### Tabelas necessárias para o MVP

```sql
-- Clínicas cadastradas
CREATE TABLE clinics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  whatsapp_number TEXT NOT NULL,
  services JSONB,          -- ["Consulta clínica", "Retorno", "Exame"]
  working_hours JSONB,     -- {"seg-sex": "08:00-18:00", "sab": "08:00-12:00"}
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Pacientes
CREATE TABLE patients (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id UUID REFERENCES clinics(id),
  name TEXT,
  phone TEXT NOT NULL,
  last_visit DATE,
  status TEXT DEFAULT 'ativo',   -- ativo | inativo
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Slots disponíveis (agenda da clínica)
CREATE TABLE slots (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id UUID REFERENCES clinics(id),
  date DATE NOT NULL,
  time TIME NOT NULL,
  duration_min INT DEFAULT 30,
  is_available BOOLEAN DEFAULT true
);

-- Agendamentos
CREATE TABLE appointments (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id UUID REFERENCES clinics(id),
  patient_id UUID REFERENCES patients(id),
  slot_id UUID REFERENCES slots(id),
  service TEXT,
  status TEXT DEFAULT 'agendado', -- agendado | confirmado | cancelado | realizado
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Estado das conversas (memória do bot por paciente)
CREATE TABLE conversations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id UUID REFERENCES clinics(id),
  patient_phone TEXT NOT NULL,
  state TEXT DEFAULT 'idle',     -- idle | identifying | scheduling | confirming
  context JSONB DEFAULT '{}',    -- dados temporários da conversa
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

---

## 🔄 Fluxo N8N — Detalhado

### Workflow Principal: "Receber mensagem e responder"

```
1. [Webhook] WAHA envia POST quando chega mensagem
      ↓
2. [Supabase - Get] Buscar estado da conversa (tabela conversations)
      ↓
3. [Supabase - Get] Buscar dados do paciente pelo telefone
      ↓
4. [Supabase - Get] Buscar próximos slots disponíveis da clínica
      ↓
5. [HTTP Request] Chamar Claude API com contexto montado
      ↓
6. [Code] Parsear resposta do Claude (JSON: {action, message, data})
      ↓
7. [Switch] Rotear por action:
   ├── "book_appointment" → Supabase: criar appointment + marcar slot
   ├── "cancel_appointment" → Supabase: cancelar + liberar slot
   ├── "update_state" → Supabase: atualizar estado da conversa
   └── "reply_only" → só enviar mensagem
      ↓
8. [HTTP Request] WAHA: enviar mensagem de resposta ao paciente
```

### Workflow Secundário: "Lembretes 24h antes" (Scheduled)

```
1. [Schedule Trigger] Roda todo dia às 09:00
      ↓
2. [Supabase] Buscar appointments do dia seguinte com status "agendado"
      ↓
3. [Loop] Para cada appointment:
   ├── Montar mensagem de lembrete personalizada
   ├── WAHA: enviar mensagem
   └── Supabase: atualizar estado para "lembrete_enviado"
```

---

## 🤖 Claude — System Prompt (estrutura base)

O prompt do Claude é **dinâmico** — o N8N injeta contexto antes de cada chamada.

```
Você é a assistente virtual da {clinic_name}, especializada em agendamentos.

SERVIÇOS DISPONÍVEIS:
{services_list}

HORÁRIOS DISPONÍVEIS (próximos 5):
{available_slots}

DADOS DO PACIENTE:
- Nome: {patient_name | "Novo paciente"}
- Última visita: {last_visit | "Nunca"}

ESTADO ATUAL DA CONVERSA: {conversation_state}
HISTÓRICO RECENTE: {last_messages}

INSTRUÇÕES:
- Seja simpática, objetiva e use linguagem informal mas profissional
- Responda SEMPRE em JSON com o formato: {"action": "...", "message": "...", "data": {}}
- Actions possíveis: reply_only | update_state | book_appointment | cancel_appointment
- Nunca invente horários — use APENAS os horários fornecidos acima
- Se o paciente pedir algo fora do escopo, informe que vai precisar falar com a recepção
```

---

## 📋 Estados da Conversa

| Estado | Descrição | Próximo estado |
|---|---|---|
| `idle` | Sem conversa ativa | `identifying` (nova mensagem) |
| `identifying` | Coletando nome e serviço desejado | `scheduling` |
| `scheduling` | Mostrando slots e aguardando escolha | `confirming` |
| `confirming` | Agendado — aguardando confirmação 24h antes | `idle` após resposta |
| `cancelled` | Paciente cancelou | `idle` |

---

## 🚀 Próximos Passos — Execução

> [!todo] Sprint 1 + 2 — Infraestrutura e Fluxo ✅ CONCLUÍDAS
> - [x] VPS assinado + WAHA rodando (Railway) ✅ 2026-04-27
> - [x] Número WhatsApp conectado ✅
> - [x] N8N configurado + webhook ativo ✅ 2026-04-20
> - [x] Supabase Auton criado + migrations + seed ✅ 2026-04-20
> - [x] Workflow Atendimento Principal (26 nós) ✅ 2026-04-24
> - [x] Workflow Confirmação D-1 (lembrete às 17h) ✅ 2026-04-24
> - [x] Workflow Lista de Espera ✅ 2026-04-24
> - [x] Claude API conectado e respondendo ✅

> [!todo] Sprint 3 — Polimento e piloto (agora)
> - [ ] Testar fluxo completo ponta-a-ponta com número real
> - [ ] Refinar system prompt com casos edge
> - [ ] Prospectar primeira clínica piloto (case gratuito 30 dias)
> - [ ] Criar deck simples de apresentação para a clínica

> [!tip] Status atual — 2026-04-27
> Infra **100% operacional**. WAHA + N8N + Supabase + Claude API funcionando. 3 workflows prontos. Próximo passo: testar end-to-end com número real e prospectar clínica piloto.

---

## 🔗 Links

- [[1-Projetos/Auton/Auton]] — Nota principal do projeto
- [[2-Pessoas/Pedro Henrique]] — Co-fundador (PH)
