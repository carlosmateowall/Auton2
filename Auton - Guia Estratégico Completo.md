---
tipo: projeto
nome: Auton - Guia Estratégico Completo
area: Trabalho & Carreira
status: ativo
prioridade: alta
data_inicio: 2026-04-23
data_limite: 2027-04-23
tags: [projeto/ativo, auton, automacao, n8n, make, estrategia, playbook]
aliases: [Guia Auton, Playbook Auton, Auton Completo]
---

# Auton — Guia Estratégico Completo

> [!info] Sobre este documento
> Guia definitivo e operacional da Auton — agência de automação de processos com n8n, Make e IA para PMEs brasileiras. Documento vivo: atualizar conforme o negócio evolui. Companheiro direto de [[Auton]].

> [!tip] Como navegar
> Cada uma das 10 seções termina com um bloco **Ação imediata** — são os próximos passos acionáveis que o fundador (Carlos) e o sócio ([[Pedro Henrique]]) podem executar hoje mesmo.

---

## 1. Visão Geral do Projeto Auton

### 1.1. O que é a Auton

A **Auton** é uma agência brasileira de automação de processos empresariais com foco em **PMEs** (pequenas e médias empresas) entre 5 e 200 funcionários. Opera com uma combinação de **n8n self-hosted**, **Make (Integromat)**, **Claude (Anthropic)** e uma camada de dados em **Supabase**, entregando soluções que eliminam trabalho manual repetitivo — tipicamente reduzindo 15 a 40 horas semanais de tarefas operacionais por cliente.

**Missão:** Libertar donos de PMEs do trabalho operacional repetitivo para que possam focar em estratégia, vendas e crescimento.

**Visão (36 meses):** Ser a referência em automação aplicada para PMEs no Centro-Oeste brasileiro, com 50+ clientes recorrentes, equipe enxuta de 8-10 pessoas e ARR (Annual Recurring Revenue) acima de R$ 2 milhões.

**Proposta de valor (uma frase):** *“Entregamos, em até 30 dias, uma automação que economiza pelo menos 20 horas por semana — ou seu dinheiro de volta.”*

### 1.2. Por que automação com n8n/Make é uma oportunidade real no Brasil em 2025-2026

O Brasil tem aproximadamente **20 milhões de PMEs** ativas (SEBRAE 2024-2025). Dessas, a grande maioria está em um estágio de **digitalização parcial**: já usam WhatsApp Business, planilhas Google, algum CRM básico (RD Station, Pipedrive, HubSpot Free) e ferramentas financeiras (Conta Azul, Bling, Omie). **Entre essas ilhas digitais existe um oceano de copia-e-cola manual.**

Fatores que criam a janela de oportunidade 2025-2027:

1. **Custo de IA caiu ~80% em 24 meses.** O que era experimento caro virou feature comoditizada. Chamadas a Claude Haiku custam frações de centavo.
2. **n8n explodiu em 2024-2025.** Comunidade brasileira robusta, documentação em PT-BR, mais de 400 integrações nativas, self-hosted a partir de R$ 30/mês.
3. **LGPD maduro.** Empresas agora preferem self-hosted para não mandar dados sensíveis para SaaS americanos.
4. **WhatsApp como eixo central.** WAHA, Evolution API e Z-API permitem integrações robustas que antes exigiam Twilio pago em dólar.
5. **Cansaço com consultoria tradicional.** PMEs estão fartas de pagar R$ 15k por um projeto SAP que nunca entra no ar. Querem entregas rápidas e mensuráveis.
6. **Escassez de talento técnico acessível.** O dono da clínica não consegue contratar um dev full-time por R$ 8k/mês — mas pode pagar R$ 2k/mês para uma agência que resolve 5 problemas.

### 1.3. Diferenciais competitivos da Auton

| Diferencial | Concorrência típica | Auton |
|---|---|---|
| **Stack principal** | Zapier/Make apenas | n8n self-hosted + Make + Claude |
| **IA no pacote** | Opcional/adicional | Embarcada desde o pacote básico |
| **Hospedagem** | Cliente arca separado | Incluída na mensalidade |
| **Tempo de entrega** | 45-90 dias | 14-30 dias |
| **Transparência** | Caixa-preta | Documentação visual + handover |
| **Modelo comercial** | Projeto fechado | Mensalidade + setup |
| **Suporte** | Ticket por e-mail | WhatsApp direto + SLA claro |
| **Garantia** | Nenhuma | Devolução se não economizar X horas |

A combinação **self-hosted + IA embarcada + mensalidade com SLA** é rara no Brasil. Agências como Take Blip e Olos são corporativas (ticket acima de R$ 20k/mês). Freelancers de Zapier são baratos mas não dão garantia. A Auton ocupa o **meio**: R$ 1.500 a R$ 5.000/mês de recorrência com profissionalismo de agência.

### 1.4. Modelo de negócio detalhado

A Auton ganha dinheiro em **4 linhas de receita**:

1. **Setup inicial (one-shot):** R$ 2.500 a R$ 15.000 por projeto, dependendo da complexidade. Cobre discovery, desenho, build e handover.
2. **Mensalidade recorrente (MRR):** R$ 800 a R$ 5.000/mês por cliente. Inclui hospedagem da automação, monitoramento, pequenos ajustes (até X horas/mês), suporte WhatsApp e atualizações evolutivas.
3. **Projetos sob demanda:** horas avulsas a R$ 180-250/h para demandas fora do escopo da mensalidade.
4. **Revenda de API e créditos:** margem de 15-25% sobre Anthropic, OpenAI, WAHA Cloud, servidor VPS etc. (transparente no contrato — o cliente aceita a margem em troca da simplicidade de uma nota fiscal única).

> [!tip] Ação imediata — Seção 1
> 1. **Hoje:** redigir a proposta de valor em uma frase e validar com 3 donos de PME conhecidos (mandar no WhatsApp e perguntar: *“isso faz sentido pra você?”*).
> 2. **Hoje:** fazer uma versão em 1 página do modelo de negócio (canvas simplificado) e subir em `1-Projetos/Auton - Canvas.md`.
> 3. **Hoje:** conversar 30 minutos com [[Pedro Henrique]] para validar os 4 diferenciais competitivos — quais vocês dois conseguem sustentar na prática?

---

## 2. Constituição e Abertura da Empresa

### 2.1. Qual tipo jurídico abrir — comparativo

| Critério | MEI | ME (LTDA Simples) | LTDA Tradicional |
|---|---|---|---|
| **Faturamento máx./ano** | R$ 81.000 | R$ 360.000 (ME) / R$ 4,8M (EPP) | Ilimitado |
| **Sócios** | Não permite | 2+ permitido | 2+ permitido |
| **Custo de abertura** | Gratuito | R$ 800-1.500 | R$ 1.500-3.000 |
| **Custo mensal** | ~R$ 75 (DAS) | R$ 200-400 (Simples + contador) | R$ 500-1.200 |
| **Complexidade contábil** | Mínima | Média | Alta |
| **Credibilidade B2B** | Baixa | Média-Alta | Alta |
| **Emissão de NF** | Sim, limitada | Sim, plena | Sim, plena |
| **Pode ter funcionários** | 1 | Ilimitado | Ilimitado |
| **Distribuição de lucros** | Não aplica | Sim, isenta IR | Sim, isenta IR |

**Recomendação Auton:** **abrir LTDA sob Simples Nacional com 2 sócios (Carlos 60% / PH 40%, ou 50/50 se preferirem igualdade), enquadrada como ME**.

Justificativa:
- MEI não suporta 2 sócios — inviável para a estrutura Carlos + PH.
- Faturamento projetado (mês 6+) ultrapassa fácil os R$ 81k/ano do MEI.
- PMEs querem emitir NF contra um CNPJ “sério”. LTDA dá credibilidade imediata.
- Simples Nacional mantém carga tributária baixa (6-11% para anexo III/V) até o faturamento bater R$ 360k-R$ 4,8M.

### 2.2. Passo a passo completo de abertura

1. **Contrato social (1-3 dias).** Contratar contador ou usar Contabilizei/Agilize para redigir. Definir capital social (recomendado R$ 1.000 a R$ 10.000 — não precisa integralizar de imediato em dinheiro). Definir objeto social amplo o suficiente para cobrir automação, consultoria em TI, desenvolvimento de software e licenciamento.
2. **Registro na Junta Comercial do DF (JCDF).** Envio eletrônico via REDESIM. Prazo médio 2-5 dias úteis.
3. **Emissão do CNPJ na Receita Federal.** Automático após deferimento na junta.
4. **Inscrição Municipal (SIURB / DF).** Obrigatória para emitir NFS-e no DF. 2-4 dias úteis.
5. **Inscrição Estadual.** **Não é necessária** se a Auton só presta serviço (ISS, não ICMS). Só precisa se revender hardware/software-produto, o que não é o caso inicial.
6. **Alvará de funcionamento.** Se operação for 100% home-office, DF permite dispensa via autodeclaração no portal da Administração Regional.
7. **Certificado digital e-CNPJ A1 ou A3.** Obrigatório para emitir NFS-e. Custo R$ 200-350/ano (Certisign, Soluti, Valid).
8. **Conta bancária PJ.** Sugeridos: **Cora** (gratuito, API nativa — útil para integrar automações da própria Auton), **InterPJ**, **Nubank PJ**. Evitar bancos tradicionais por custo.
9. **Emissor de NFS-e.** No DF, usar o sistema da Secretaria de Fazenda; para escalar, migrar para Enotas, NFE.io ou Omie.

Prazo total realista: **10 a 20 dias corridos** do contrato até emitir a primeira NF.

### 2.3. CNAEs recomendados

| CNAE | Descrição | Por quê |
|---|---|---|
| **6201-5/01** | Desenvolvimento de programas de computador sob encomenda | Atividade principal — automações customizadas |
| **6202-3/00** | Desenvolvimento e licenciamento de software customizáveis | Futuro SaaS/produtos |
| **6204-0/00** | Consultoria em TI | Consultoria pré-projeto |
| **6311-9/00** | Tratamento de dados, provedores de serviços em nuvem | Hospedagem n8n para clientes |
| **7020-4/00** | Atividades de consultoria em gestão empresarial | Diagnóstico de processos |
| **8599-6/04** | Treinamento em desenvolvimento profissional | Futuro — cursos e treinamentos |

Colocar **6201-5/01 como atividade principal** (tributação mais favorável no Simples Anexo III, alíquota inicial 6%).

### 2.4. Regime tributário ideal

**Simples Nacional — Anexo III** (se fator R ≥ 28%, ou seja, folha de pagamento ≥ 28% do faturamento).

- Faturamento até R$ 180k/ano: alíquota ~6%
- Faturamento R$ 180k-360k: ~11,2%
- Faturamento R$ 360k-720k: ~13,5%

**Se fator R < 28%** (pouca folha), cai no **Anexo V**, que começa em 15,5% — bem pior. Estratégia: **pro-labore de Carlos e PH de ~R$ 3.000 cada** mantém fator R acima de 28%.

Lucro Presumido só vale a pena depois do teto do Simples (R$ 4,8M/ano). Até lá, Simples ganha na maioria dos cenários.

### 2.5. Custos de abertura e manutenção

**Abertura (one-shot):**

| Item | Custo |
|---|---|
| Honorários abertura (Contabilizei ou contador local) | R$ 800-1.200 |
| Taxas Junta + Inscrição Municipal | R$ 150-300 |
| Certificado digital e-CNPJ A1 | R$ 250 |
| Primeiro capital de giro em conta | R$ 1.000 (sugerido) |
| **Total abertura** | **R$ 2.200-2.750** |

**Manutenção mensal:**

| Item | Custo/mês |
|---|---|
| Contador (Contabilizei Flex ou Agilize) | R$ 150-250 |
| DAS Simples (faturando R$ 10k/mês, ~6%) | R$ 600 |
| INSS pro-labore sócios (2×11% de R$ 3k) | R$ 660 |
| Certificado digital (diluído/mês) | R$ 21 |
| Conta PJ (Cora) | R$ 0 |
| **Total mensal (faturando R$ 10k)** | **~R$ 1.430** |

### 2.6. Contador: precisa? Como escolher?

**Sim, precisa.** Mesmo no Simples, o volume de apurações mensais, folha, eventual substituição tributária e DCTFWeb tornam inviável fazer sozinho.

Dois caminhos:
- **Contabilidade digital (Contabilizei, Agilize, Contabilix):** R$ 150-250/mês, ótimo no início, péssimo quando começar a ter funcionários CLT e questões tributárias complexas.
- **Contador local (Brasília):** R$ 400-600/mês, mais próximo, útil quando crescer.

**Recomendação:** começar com **Contabilizei** nos primeiros 12 meses; migrar para contador local quando tiver 1º CLT ou ARR acima de R$ 500k.

> [!tip] Ação imediata — Seção 2
> 1. **Hoje:** decidir com [[Pedro Henrique]] a divisão societária (60/40 ou 50/50) e anotar em `1-Projetos/Auton - Decisões Societárias.md`.
> 2. **Hoje:** abrir conta gratuita na Contabilizei e solicitar simulação de abertura de LTDA no DF.
> 3. **Esta semana:** reservar o nome da empresa na JCDF (busca de viabilidade online, gratuito).

---

## 3. Investimento Inicial (orçamento de até R$ 5.000)

### 3.1. Breakdown detalhado — como alocar os R$ 5.000

| Categoria | Item | Custo | Prioridade |
|---|---|---|---|
| **Constituição** | Abertura LTDA + certificado + taxas | R$ 1.200 | Crítica |
| **Infraestrutura** | VPS Hetzner CPX21 (3 meses antecipados) | R$ 180 | Crítica |
| **Infraestrutura** | Domínio .com.br + .com + e-mail Google Workspace (3 meses × 2 contas) | R$ 300 | Crítica |
| **Software** | Make (plano Core, 3 meses) | R$ 300 | Alta |
| **Software** | Claude API — crédito inicial | R$ 500 | Alta |
| **Software** | Notion Team (3 meses, 2 seats) | R$ 240 | Média |
| **Software** | Figma Free + Canva Pro (3 meses) | R$ 70 | Média |
| **Comercial** | LinkedIn Premium Business (2 meses) | R$ 400 | Alta |
| **Comercial** | Identidade visual (freelancer 99designs ou Workana) | R$ 500 | Média |
| **Comercial** | Landing page (Framer Free + domínio custom) | R$ 0 | Crítica |
| **Contábil** | Contabilizei (3 meses) | R$ 600 | Crítica |
| **Reserva** | Capital de giro / imprevistos | R$ 710 | Crítica |
| **TOTAL** | | **R$ 5.000** | |

### 3.2. Prioridades — o que contratar primeiro

Na ordem literal dos primeiros 15 dias:

1. **Abertura da empresa** (sem CNPJ, nada avança)
2. **Domínio + e-mail profissional** (ninguém contrata de @gmail)
3. **VPS + n8n self-hosted funcionando** (a fábrica precisa estar de pé)
4. **Landing page mínima viável** (1 página com proposta, 3 cases, botão WhatsApp)
5. **Conta na Claude API** (fluxos com IA diferenciam desde o 1º case)
6. **Notion organizado** (base de conhecimento + CRM inicial)
7. **LinkedIn Premium e perfis otimizados** de Carlos e PH
8. **Make** (só ativar quando tiver 1º cliente que exija algo que n8n não faz bem)

### 3.3. O que pode ser gratuito ou adiado

| Item | Alternativa gratuita ou adiamento |
|---|---|
| Make R$ 100/mês | Adiar — começar 100% no n8n self-hosted |
| Identidade visual R$ 500 | Usar Canva gratuito + template; contratar designer só no mês 3 |
| Notion R$ 80/mês | Plano Free basta para 2-5 pessoas |
| CRM pago | HubSpot Free cobre até 1 milhão de contatos |
| Gestão de projetos | Linear Free ou ClickUp Free |
| Emissor NF | Portal do DF é gratuito até faturamento alto |
| Comunicação interna | WhatsApp + Discord gratuito |
| Videoconferência | Google Meet gratuito (via Workspace) |
| Proposta comercial | Google Docs + template PDF do Canva |
| Anúncios pagos | Zero — começar 100% orgânico + prospecção ativa |

### 3.4. Ferramentas essenciais com custos reais

| Ferramenta | Plano inicial | Custo real 2026 |
|---|---|---|
| n8n self-hosted | Community Edition | R$ 0 (só VPS) |
| Make | Core | R$ 105/mês |
| Claude API | Pay-as-you-go | ~R$ 200-500/mês inicial |
| Supabase | Free → Pro | R$ 0 → R$ 130/mês |
| VPS Hetzner CPX21 | 3 vCPU / 4GB / 80GB | R$ 60/mês |
| Cloudflare | Free | R$ 0 |
| Google Workspace Business Starter | por usuário | R$ 35/usuário/mês |
| Notion | Plus | R$ 80/usuário/mês (ou Free) |
| HubSpot Free | CRM | R$ 0 |
| Linear Free | Gestão | R$ 0 |
| Stripe/Asaas/Pagar.me | Recebimentos | 2-4% por transação |
| Asaas | Boletos/Pix PJ | R$ 0 mensalidade + R$ 1,99 por boleto |
| WAHA (self-hosted) | WhatsApp API | R$ 0 + VPS |
| Evolution API (alternativa) | WhatsApp | R$ 0 self-hosted |
| Certificado digital A1 | Anual | R$ 250/ano |
| ChatGPT Plus ou Claude Pro | IA pessoal | R$ 100/mês/conta |

### 3.5. Reserva de emergência e capital de giro

**Regra de ouro:** nunca operar sem **3 meses de custo fixo** em conta. Com custo fixo estimado de R$ 2.500/mês nos primeiros meses, reservar no mínimo **R$ 7.500** assim que possível — ideal alcançado com os primeiros 2-3 clientes fechados.

No orçamento inicial de R$ 5.000, apenas R$ 710 ficam como buffer. É pouco. Estratégia:
- **Mês 1-2:** Carlos e PH não retiram pro-labore. Todo caixa vira reserva.
- **Mês 3:** com 2 clientes fechados (~R$ 3k/mês MRR + setup), começar pro-labore simbólico (R$ 1.500 cada).
- **Mês 6:** reserva ≥ 3 meses custos, pro-labore ajustado para R$ 3.000 cada (para manter fator R).

> [!warning] Cuidado com comprar ferramentas antes de vender
> Todo fundador quer “montar o stack perfeito” no mês 1. Isso queima caixa. **Regra Auton:** ferramenta só entra depois que um cliente real paga por ela. Se o primeiro cliente não precisa de Make, Make não é assinado. Se precisa de Airtable, Airtable é assinado no dia do fechamento.

> [!tip] Ação imediata — Seção 3
> 1. **Hoje:** transferir R$ 5.000 para a conta PJ (quando aberta) e criar planilha de controle mensal em `3-Recursos/Auton - Controle Financeiro.md` (ou como .xlsx).
> 2. **Hoje:** travar que Make só entra no mês em que um cliente exigir.
> 3. **Esta semana:** reservar domínio `auton.com.br` e `auton.ai` (se disponíveis) antes que alguém pegue.

---

## 4. Projeção Financeira e Crescimento ao Longo do Tempo

### 4.1. Cenário realista de receita

Premissas: 2 sócios trabalhando part-time no início (Carlos ainda na faculdade + estágio BB, PH com atividades próprias). Entrega média por mês: 1-2 setups novos + manutenção de base.

| Marco | Clientes ativos | MRR médio | Setup mês | Receita bruta/mês | Custo fixo | Resultado |
|---|---|---|---|---|---|---|
| **Mês 1** | 0 | R$ 0 | R$ 0 | R$ 0 | R$ 2.500 | -R$ 2.500 |
| **Mês 3** | 2 | R$ 1.500/cliente = R$ 3.000 | R$ 3.500 (1 setup) | R$ 6.500 | R$ 3.500 | +R$ 3.000 |
| **Mês 6** | 5 | R$ 1.800 × 5 = R$ 9.000 | R$ 4.000 (1 setup) | R$ 13.000 | R$ 5.500 | +R$ 7.500 |
| **Mês 12** | 12 | R$ 2.000 × 12 = R$ 24.000 | R$ 8.000 (2 setups) | R$ 32.000 | R$ 11.000 | +R$ 21.000 |
| **Mês 24** | 28 | R$ 2.500 × 28 = R$ 70.000 | R$ 15.000 (3 setups) | R$ 85.000 | R$ 28.000 | +R$ 57.000 |
| **Mês 36** | 50 | R$ 3.000 × 50 = R$ 150.000 | R$ 25.000 (5 setups) | R$ 175.000 | R$ 55.000 | +R$ 120.000 |

### 4.2. Break-even

**Break-even operacional ocorre entre o mês 2 e 3**, com **2 a 3 clientes pagantes**. A partir dos 5 clientes (mês 6), a operação passa a gerar caixa suficiente para o primeiro pró-labore decente (R$ 3k/cada) + contratar 1º freelancer.

**Break-even total (considerando investimento inicial R$ 5.000 como payback)** deve ocorrer no **mês 4-5**.

### 4.3. Como reinvestir lucros — por fase

**Fase 1 (mês 1-6): sobrevivência e validação**
- 100% do lucro vai para reserva e aquisição de ferramentas sob demanda.
- Zero pró-labore nos primeiros 2 meses.
- Foco: 5 clientes pagantes e NPS ≥ 8.

**Fase 2 (mês 7-18): consolidação**
- 40% lucro → reinvestimento (freelancers, marketing orgânico, conteúdo)
- 40% lucro → pró-labore + distribuição de lucros
- 20% lucro → reserva até atingir 6 meses de custo fixo

Contratações típicas nesta fase (PJ, por demanda):
- **1 dev júnior n8n** (R$ 3-4k/mês dedicado part-time)
- **1 social media/growth** (R$ 1.500-2.500/mês)
- **1 SDR/prospector** (R$ 2.000 fixo + comissão de 10% MRR 1º mês)

**Fase 3 (mês 19-36): escala**
- 50% lucro → distribuição de lucros aos sócios
- 30% lucro → contratações CLT e infraestrutura
- 20% lucro → P&D interno (produto SaaS, cursos)

Contratações Fase 3:
- Head de Operações (R$ 8-12k CLT)
- 2-3 devs pleno (R$ 6-8k cada)
- 1 designer de processos (R$ 5-7k)
- 1 financeiro/RH part-time

### 4.4. Investimentos futuros recomendados por fase

| Fase | Investimentos |
|---|---|
| **Fase 1** | Melhoria do setup dev (monitor extra para Carlos, licença Cursor/Windsurf, segundo VPS para staging) |
| **Fase 2** | Identidade visual profissional (R$ 3-5k), vídeos institucionais, primeira campanha paga (R$ 2-3k Meta Ads test), acessoria contábil especializada em SaaS |
| **Fase 3** | Escritório híbrido coworking (R$ 1.500-3k/mês), produto SaaS próprio (MVP R$ 20-40k), branding robusto (R$ 10-20k), eventos presenciais (RD Summit, Web Summit Rio) |

### 4.5. Ticket médio por cliente e recorrência

| Perfil de cliente | Setup médio | MRR médio | LTV estimado (24 meses) |
|---|---|---|---|
| **Micro (clínicas, escritórios pequenos)** | R$ 2.500 | R$ 800-1.200 | R$ 27.500 |
| **PME pequena (5-30 func.)** | R$ 5.000 | R$ 1.800-2.500 | R$ 56.000 |
| **PME média (30-100 func.)** | R$ 8.000-12.000 | R$ 3.000-5.000 | R$ 104.000 |
| **PME+ (100-200 func.)** | R$ 12.000-20.000 | R$ 5.000-10.000+ | R$ 192.000+ |

**Mix ideal no mês 12:** 40% micro, 45% pequena, 15% média. Evita dependência de poucos clientes grandes (risco) e garante volume de casos para o marketing.

**Churn aceitável:** ≤ 5%/mês no ano 1, caindo para ≤ 2%/mês no ano 2.

> [!tip] Ação imediata — Seção 4
> 1. **Hoje:** criar planilha `Auton - Projeção Financeira.xlsx` com os 36 meses e colunas editáveis para ajustar por cenário (conservador/realista/otimista).
> 2. **Hoje:** definir meta pessoal de break-even: mês 3, 2 clientes fechados.
> 3. **Esta semana:** validar se o ticket médio proposto faz sentido conversando com 3 potenciais clientes (pesquisa de preço, não venda).

---

## 5. Ferramentas e Stack Tecnológico

### 5.1. Stack principal — n8n vs Make

| Critério | n8n (self-hosted) | Make (Integromat) |
|---|---|---|
| **Modelo** | Open source, self-host | SaaS proprietário |
| **Preço** | Custo da VPS (~R$ 60/mês) | R$ 105-420/mês por seat |
| **Curva de aprendizado** | Média-alta | Baixa |
| **Flexibilidade** | Máxima — custom code, nodes próprios | Alta mas limitada |
| **Integrações prontas** | 400+ | 1800+ |
| **Execuções ilimitadas** | Sim | Paga por operação |
| **Branding cliente** | Pode hospedar no domínio do cliente | Não |
| **LGPD/dados sensíveis** | Excelente (self-host Brasil) | Dados nos EUA |
| **Debug** | Ótimo (logs completos) | Excelente visual |
| **Community PT-BR** | Muito ativa 2025 | Média |

**Regra Auton:**
- **n8n self-hosted** é o padrão para **80%** dos projetos. Cliente não paga por operação, e a margem é maior.
- **Make** entra quando:
  - O cliente já tem conta Make e quer manter.
  - Há integrações que só o Make tem pronta (ex: certos ERPs internacionais, apps muito específicos).
  - O projeto é de baixa criticidade e o cliente prefere SaaS.
  - Para protótipos rápidos em fase de discovery.

### 5.2. Outras ferramentas recomendadas

**CRM (interno Auton):**
- **HubSpot Free** (até 1 milhão de contatos) — suficiente até mês 18.
- Alternativa: **Notion CRM template** (para quem gosta de tudo num lugar só).
- Fase 3: migrar para **HubSpot Starter pago** ou **Pipedrive**.

**Gestão de projetos:**
- **Linear Free** (até 250 issues) — melhor UX de todas.
- Alternativa: **ClickUp Free** (mais robusto mas pesado).
- Alternativa: **Notion Projects** (se já estiver no Notion).

**Comunicação interna:**
- **WhatsApp grupo Auton** (sócios + freelas) para urgência.
- **Discord Auton** (canais: #geral, #projetos, #clientes, #conhecimento, #inbox-claude).
- **Google Meet** (via Workspace) para calls com clientes.

**Proposta comercial:**
- **Pandadoc** (plano gratuito 3 docs/mês) ou **Tractora** (BR, R$ 79/mês).
- Enquanto isso: **Google Docs com template customizado** + PDF exportado.

**Faturamento/cobrança:**
- **Asaas** (split, boleto/pix, recorrência automática — essencial para recorrência).
- Alternativa: **InterPJ + Pix recorrente manual** (mês 1-2 só).
- Para cartão internacional: **Stripe**.

**Suporte:**
- **WhatsApp Business** (via WAHA) com triagem por Claude.
- **Plausible** ou **PostHog** self-hosted (dashboard de SLA público para o cliente).
- **UptimeRobot** gratuito para monitorar instâncias n8n dos clientes.

### 5.3. Gratuito vs pago — o que vale a pena

| Ferramenta | Versão gratuita aguenta até quando? |
|---|---|
| HubSpot Free | Sempre (exceto funções avançadas) |
| Notion Free | 2-5 pessoas, depois migra |
| Linear Free | 250 issues, suficiente 12+ meses |
| Figma Free | 3 arquivos; passa para Pro no mês 6 |
| Google Workspace | Pagar desde o dia 1 (R$ 35/usuário) |
| Cloudflare Free | Quase sempre — plano Pro só p/ clientes grandes |
| Claude Pro | R$ 100/mês vale cada centavo (já pago por Carlos) |
| Make Free | 1000 operações — insuficiente para cliente real |
| n8n Cloud | Pague só VPS, nunca assinar nuvem n8n |

### 5.4. Infraestrutura — onde hospedar n8n self-hosted

| Provedor | CPX21 (3vCPU/4GB) | Vantagens | Desvantagens |
|---|---|---|---|
| **Hetzner (Alemanha/EUA)** | R$ 55-70/mês | Melhor custo-benefício, performance top | Fora do BR (latência +150ms p/ alguns serviços) |
| **Contabo** | R$ 40/mês equivalente | Barato | Performance variável |
| **DigitalOcean** | R$ 120/mês | UX top, comunidade | 2x mais caro que Hetzner |
| **Hostinger VPS BR** | R$ 60/mês | Datacenter BR, latência baixa | Suporte técnico fraco |
| **Railway** | R$ 50-200/mês | Deploy 1-clique | Caro em escala |
| **Render** | similar | Bom para protótipo | Memória limitada |
| **AWS Lightsail BR** | R$ 90/mês | Confiabilidade AWS | Setup mais complexo |
| **Próprio (home)** | R$ 0 | Zero custo | Uptime ruim, IP dinâmico |

**Recomendação Auton:**
- **Produção Auton e clientes médios:** Hetzner CPX21 + Cloudflare Tunnel (dá IP estável + HTTPS grátis).
- **Clientes grandes/LGPD estrito:** Hostinger VPS BR ou AWS BR.
- **Staging e labs:** Railway (facilidade de deploy).

**Arquitetura sugerida:**
```
Domínio (ex: cliente.auton.com.br)
       ↓
  Cloudflare (DNS + DDoS + CDN)
       ↓
  VPS Hetzner com Docker
       ↓
  ┌─────────────┬──────────────┬─────────────┐
  │   n8n       │  Postgres    │   WAHA      │
  │ (containers │   (DB        │ (WhatsApp   │
  │ separados   │  compartilh) │   API)      │
  │ por cliente)│              │             │
  └─────────────┴──────────────┴─────────────┘
```

Usar **Docker Compose + Traefik** para roteamento automático + **Portainer** para gestão visual. **Um VPS aguenta 3-5 clientes pequenos**; clientes grandes ganham VPS dedicada (cobrada separadamente ou embutida no pacote).

### 5.5. Stack de produtividade interna

| Função | Ferramenta |
|---|---|
| Conhecimento (base Auton) | **Obsidian** (Carlos já usa) + **Notion** (compartilhado) |
| Assistente pessoal | **Claude** (via Cowork + Claude Code) |
| IDE | **Cursor** ou **Windsurf** com Claude Sonnet |
| Versionamento | **GitHub Pro** (R$ 21/mês por seat) |
| Backup/Secrets | **1Password Business** (R$ 40/seat/mês) ou **Bitwarden Free** |
| Comunicação cliente | **WhatsApp Business + WAHA** |
| Demonstração | **Loom Free** (até 25 vídeos) |
| Automação pessoal | **n8n self-hosted Auton Ops** (dogfooding) |

> [!tip] Ação imediata — Seção 5
> 1. **Hoje:** subir VPS Hetzner CPX21 e instalar n8n + Postgres + Traefik via Docker Compose. Usar `auton.com.br` como domínio raiz.
> 2. **Hoje:** criar repositório `github.com/auton-br/infra` com docker-compose + README de onboarding.
> 3. **Esta semana:** dogfooding — migrar pelo menos 2 automações pessoais do Carlos (Inbox Obsidian, resumo semanal Claude) para o n8n da Auton.

---

## 6. Uso do Claude (Anthropic) no Projeto Auton

### 6.1. Como integrar Claude via API em fluxos n8n/Make

**n8n tem node oficial do Anthropic Claude** (adicionado 2024/2025). Configuração:
1. Criar workspace na Anthropic Console e gerar API Key.
2. No n8n, adicionar credencial `Anthropic API`.
3. Usar node `Anthropic` com modelo (Haiku/Sonnet/Opus), system prompt e mensagens.
4. Retorno vem como JSON estruturado; downstream processa `.content[0].text`.

**Padrão de arquitetura recomendado (Auton Standard Claude Flow):**

```
Trigger (WhatsApp/Form/Email)
    ↓
Normalizer Node (extrai texto, user_id, context)
    ↓
Context Loader (busca histórico em Supabase)
    ↓
Claude Node (system prompt + histórico + nova mensagem)
    ↓
Parser (valida output, trata JSON estruturado se houver)
    ↓
Router (decide próxima ação: responder, escalar, armazenar)
    ↓
Action Node (envia WhatsApp, cria card Trello, envia email etc.)
    ↓
Logger (salva em Supabase para auditoria)
```

**Make:** módulo oficial `Anthropic Claude` também existe desde 2024. Mesmo padrão.

### 6.2. Casos de uso práticos — para clientes

**Atendimento WhatsApp (SAC 1º nível):**
- Claude Haiku triageia mensagens do cliente final.
- Se dúvida simples (horário, preço, localização): responde direto.
- Se exige humano: encaminha com resumo + sugestão de resposta.
- Resultado típico: **60-75% de redução em volume no humano**.

**Triagem de leads:**
- Formulário do site → Claude classifica em “quente / morno / frio” baseado no texto livre.
- Envia para CRM com tag e próxima ação.
- Resultado: **follow-up 10x mais rápido**, conversão +30-50%.

**Geração de conteúdo:**
- Briefing curto do cliente → Claude gera 5 variações de post LinkedIn + 3 carrosséis Instagram.
- Revisão humana rápida e publicação.
- Reduz 2h de briefing/redação para 15 minutos.

**Análise de dados e relatórios:**
- Claude recebe CSV ou dados Supabase e gera insights em português.
- Entrega no e-mail toda segunda: “resumo semanal da sua operação”.

**Processamento de documentos:**
- Upload PDF → Claude extrai campos estruturados (número da nota, CNPJ, valor).
- Alimenta ERP/planilha automaticamente.
- Combina com OCR (Textract, Azure Document Intelligence) para PDFs escaneados.

**Qualificação BANT / SPIN em vendas:**
- Transcrição de call (via Fireflies/Otter/Fathom) → Claude extrai BANT + próximos passos + risco.
- Salva no CRM e notifica SDR.

**Atendimento e-commerce:**
- Cliente pergunta sobre pedido via WhatsApp.
- Claude consulta API do Shopify/Tray via function calling → responde status.

### 6.3. Uso do Claude internamente — na operação da Auton

- **Propostas comerciais:** template + briefing do lead → proposta formatada em minutos.
- **Documentação de fluxos:** screenshot ou JSON export do n8n → Claude gera documentação em markdown para handover.
- **Código:** Cursor + Claude Sonnet para desenvolvimento de nodes customizados e scripts.
- **Onboarding cliente:** Claude gera manual de uso específico com base no fluxo entregue.
- **Suporte interno:** Discord bot ou Obsidian chat que responde dúvidas sobre padrões Auton.
- **Consolidação de aprendizados:** Claude analisa semanalmente os tickets/issues e extrai padrões para virar post ou melhoria de processo.

### 6.4. Claude Cowork para gestão do conhecimento da Auton

Carlos já usa [[Cowork]] neste vault Obsidian. **Replicar para a Auton:**
1. Criar vault Obsidian compartilhado `Auton Vault` (Git privado + Obsidian Sync ou self-host Livesync).
2. Estruturar com PARA: projetos de clientes, áreas (vendas, operações, finanças, conhecimento), recursos (templates, padrões, snippets), arquivo.
3. Cowork da Auton atua como “segundo cérebro da empresa”:
   - Documenta decisões após cada reunião.
   - Gera resumos semanais para os sócios.
   - Cruza informações entre clientes para identificar padrões.
   - Produz onboarding automático quando entra novo freelancer.

Estrutura sugerida:
```
Auton Vault/
├── CLAUDE.md                    (instruções padronizadas)
├── 00-Inbox/
├── 01-Clientes/
│   └── {Cliente}/
│       ├── Contrato.md
│       ├── Fluxos.md
│       ├── Reuniões/
│       └── Entregas/
├── 2-Pessoas/
├── 03-Comercial/
│   ├── Propostas/
│   ├── Templates/
│   └── Pipeline.base
├── 04-Operações/
│   ├── Padrões Auton/
│   ├── Runbooks/
│   └── Incidentes/
├── 05-Conhecimento/
└── 06-Templates/
```

### 6.5. Boas práticas — prompts, custos, modelo certo

**Escolha de modelo:**
- **Haiku 4.5** (mais barato): triagem, classificação, respostas curtas de SAC, geração em massa.
- **Sonnet 4.6** (padrão): redação de proposta, análise de documento, respostas complexas.
- **Opus 4.6** (premium): raciocínio complexo, auditoria de fluxos, tomada de decisão crítica.

**Custos estimados (valores de referência, checar tabela oficial):**

| Modelo | Input ($/MTok) | Output ($/MTok) | Uso típico |
|---|---|---|---|
| Haiku 4.5 | ~$1 | ~$5 | SAC, triagem |
| Sonnet 4.6 | ~$3 | ~$15 | Geral |
| Opus 4.6 | ~$15 | ~$75 | Casos críticos |

**Regra prática:** 1 atendimento WhatsApp típico = ~1000 tokens in + 300 out. Com Haiku, custa fração de centavo. Cliente médio com 500 atendimentos/mês gasta **R$ 5-15/mês em API** — pode ser revendido por R$ 50-100/mês com margem.

**Padrões de prompt Auton:**
1. **Sempre system prompt robusto** (papel, tom, limites, formato de saída).
2. **Sempre output estruturado** (JSON schema) quando for alimentar outro sistema.
3. **Sempre exemplos few-shot** em casos ambíguos.
4. **Sempre guardrails:** “se a pergunta sair do escopo X, responda: ‘vou encaminhar para um humano’.”
5. **Logs sempre.** Salvar prompt + resposta + latência + custo em Supabase para auditoria.

**Quando usar Claude vs outros modelos:**
- **Claude:** raciocínio em português, textos longos, nuance cultural brasileira, instrução complexa.
- **GPT-4o / GPT-5:** quando cliente exige “OpenAI” por nome, function calling complexo legado, geração de imagem (Claude não gera).
- **Gemini 2.x:** multimodal pesado (vídeo, áudio longo), contexto muito grande (2M+ tokens).
- **Modelos abertos (Llama, Mistral via Groq):** volume altíssimo e commoditizado, onde custo é crítico.

### 6.6. Diferenciais ao oferecer IA (Claude) nos pacotes

1. **Marketing direto:** “Auton + Claude: a IA que pensa em português e não alucina em LGPD.”
2. **Pacotes tier-upgradable:** Plano Start (n8n puro) → Plano IA (n8n + Claude Haiku) → Plano IA+ (n8n + Claude Sonnet + agente completo).
3. **Business case claro:** mostrar redução de custo de mão de obra (1 atendente SAC = R$ 2.500/mês; automação com Claude = R$ 300/mês operacional → ROI 8x).
4. **Parceria formal:** avaliar programa de parceiros Anthropic (em evolução 2025-2026).
5. **Eventos e posicionamento:** publicar no LinkedIn cases com Claude — cria associação marca Auton ↔ IA confiável.

> [!tip] Ação imediata — Seção 6
> 1. **Hoje:** criar workspace Auton na Anthropic Console e gerar API key dedicada (separada da pessoal do Carlos).
> 2. **Hoje:** documentar em `3-Recursos/Padrões Claude na Auton.md` os 5 padrões de prompt da seção 6.5.
> 3. **Esta semana:** construir template n8n reusável “Auton Standard Claude Flow” e subir no GitHub como node-flow export.

---

## 7. Boas Práticas Operacionais

### 7.1. Estruturar e documentar fluxos para clientes

**Padrão de nomeação de workflows n8n:**
`[ClienteID]_[Processo]_[Trigger]_v[versão]`
Exemplo: `ACME_TriagemLead_Form_v2`

**Estrutura mínima de cada workflow:**
1. **Bloco de entrada (Trigger)** com Sticky Note explicando o que dispara.
2. **Validação de input** (rejeita dados inválidos com log).
3. **Núcleo da lógica** (nomes claros em cada node).
4. **Tratamento de erro** (On Error → notificar Discord + salvar no Postgres).
5. **Saída** (ação final com confirmação).
6. **Logger** (escreve em tabela `automation_logs` com timestamp, duração, status).

**Documentação entregue ao cliente (template):**
- **1 Overview.md:** o que o fluxo faz, gatilho, saída, SLA.
- **2 Setup.md:** credenciais necessárias, variáveis, instruções para mudar parâmetros comuns.
- **3 Runbook.md:** o que fazer quando der erro (se X acontecer, fazer Y).
- **4 Changelog.md:** versões e o que mudou.
- **5 Architecture.excalidraw/Mermaid:** diagrama visual.

### 7.2. Contratos — o que incluir

**Cláusulas essenciais em todo contrato Auton:**

| Cláusula | O que cobrir |
|---|---|
| **Objeto** | Descrição precisa dos fluxos (número, trigger, resultado esperado) |
| **Escopo (positivo e negativo)** | O que está incluído e, explicitamente, o que NÃO está |
| **Propriedade intelectual** | Fluxos criados com elementos reusáveis Auton ficam licenciados ao cliente; templates genéricos permanecem Auton |
| **SLA** | Tempo de resposta, tempo de correção, janela de manutenção (ex: resposta 4h úteis, fix 24h úteis, 99,5% uptime) |
| **Credenciais** | Cliente fornece; Auton não armazena em aberto; uso de Vaultwarden/1Password |
| **LGPD** | Papéis (controlador vs operador), finalidade, base legal, retenção |
| **Prazo e renovação** | 12 meses com renovação automática, rescisão com aviso de 60 dias |
| **Multa rescisória** | Se sair antes de 6 meses, paga 50% do restante (protege investimento setup) |
| **Reajuste anual** | IGP-M ou IPCA |
| **Limite de horas** | Mensalidade cobre até X horas/mês; excedente a R$ 200/h |
| **Responsabilidade limitada** | Cap de responsabilidade = valor pago nos últimos 12 meses |
| **Jurisdição e foro** | Brasília |

**Documentos complementares:**
- **ANS (Acordo de Nível de Serviço):** detalha SLA, penalidades por descumprimento.
- **TAP (Termo de Aceite do Projeto):** assinado ao final do setup — trava escopo e inicia mensalidade.
- **Adendo LGPD:** DPA (Data Processing Agreement).

### 7.3. SLA e suporte pós-entrega

**Tiers padrão:**

| Plano | Tempo resposta | Tempo correção | Canal | Uptime |
|---|---|---|---|---|
| **Start** | 1 dia útil | 3 dias úteis | E-mail | 99,0% |
| **Pro** | 4h úteis | 1 dia útil | WhatsApp | 99,5% |
| **Enterprise** | 1h útil | 4h | WhatsApp + on-call | 99,9% |

**Monitoramento:**
- UptimeRobot ping cada 5 min em cada workflow crítico (webhook healthcheck).
- Alerta Discord + WhatsApp se falhar 3 checks seguidos.
- Relatório mensal automático ao cliente: uptime, volume de execuções, tempo economizado estimado.

### 7.4. Versionamento e manutenção

- **Git para tudo:** exports JSON dos workflows n8n vão para `github.com/auton-br/clientes/{cliente}` (repo privado por cliente).
- **CI/CD:** push em `staging` → deploy em ambiente staging; push em `main` com tag → deploy produção.
- **Testes:** workflow de “smoke test” que roda após deploy validando caminhos felizes.
- **Backup Postgres:** snapshot diário + retenção 30 dias. Usar script `pg_dump` + upload S3/Backblaze.
- **Atualização n8n:** avaliar minor updates a cada 30 dias; major updates em janela planejada com cliente.

### 7.5. Onboarding do cliente — processo ideal

**Dia 0 (assinatura):**
- Contrato + ANS + 1ª fatura (setup + 1º mês).
- Kickoff call agendada (60 min).
- Canal WhatsApp dedicado criado.
- Cliente recebe 1-pager: “Próximos passos + o que precisamos de você.”

**Dia 1-7 (discovery):**
- Kickoff call: mapeia 3-5 processos candidatos, escolhe 1-2 para setup inicial.
- Entrega **Playbook do Processo Atual** (documento com fluxo atual em BPMN/Mermaid).
- Alinhamento sobre KPIs a serem medidos.

**Dia 8-21 (build):**
- Workflow construído em staging.
- Demo intermediária dia 14 (30 min).
- Ajustes.

**Dia 22-28 (handover):**
- Treinamento (1-2h) da equipe do cliente.
- Documentação entregue (Notion/PDF).
- TAP assinado → inicia produção + mensalidade.

**Dia 30:**
- Check-in de valor: “Quantas horas economizou essa semana?”
- Primeiro relatório mensal gerado automaticamente.

**Dia 60 e 90:**
- Reunião quartet review (QBR): resultados + próximas automações.
- Upsell natural.

### 7.6. Como escalar sem perder qualidade

1. **Padronize antes de delegar.** Runbook para cada tipo de automação antes de contratar.
2. **Templates reusáveis.** 80% de qualquer projeto é variação de padrões já criados.
3. **Revisão obrigatória de código.** Nenhum workflow vai para produção sem review de 2º par.
4. **Limite de clientes por PM.** 1 gestor não carrega mais que 8-10 clientes ativos.
5. **Pesquisa NPS mensal automatizada.** Se NPS < 7, PM contata em 24h.
6. **KPIs internos no dashboard.** MRR, churn, NPS, tickets abertos, SLA. Revisão semanal.
7. **Pós-mortem de incidentes.** Todo downtime > 30 min gera post-mortem documentado.

> [!tip] Ação imediata — Seção 7
> 1. **Hoje:** criar pasta `06-Templates/` no Auton Vault com o skeleton de: contrato, ANS, TAP, proposta, onboarding 1-pager.
> 2. **Hoje:** criar repositório `auton-br/infra` e `auton-br/templates-n8n` no GitHub com 1 workflow exemplo padronizado.
> 3. **Esta semana:** escrever Runbook v1 para 3 tipos de automação mais prováveis (triagem WhatsApp, integração form→CRM, geração de relatório semanal).

---

## 8. Aquisição de Clientes — Como Prospectar PMEs

### 8.1. Prospecção ativa

**LinkedIn Sales Navigator (ou Premium Business):**
- Filtros: região Brasília/DF + Entorno, empresas 10-200 funcionários, setores-alvo (clínicas, escritórios de advocacia, imobiliárias, e-commerce, indústrias leves).
- Meta: **50 conexões novas por semana por sócio** + **20 mensagens personalizadas por semana**.
- Abordagem em 3 toques:
  1. Conexão com nota curta.
  2. 3-5 dias depois: mensagem de valor (não venda — oferta de um audit gratuito).
  3. 7-10 dias depois: case relevante + CTA de 15 min de call.

**Cold email (via Apollo.io / Lemlist / Instantly):**
- Lista: exportar do LinkedIn + enriquecer com Apollo (R$ 100-200/mês).
- Sequência 4 toques em 14 dias, 80% soft e 20% pitch.
- Taxa esperada: 0,5-2% de reunião agendada — volume resolve.

**WhatsApp profissional (com autorização / opt-in):**
- Nunca spammar. Usar só após contato prévio (LinkedIn, indicação, feira).
- Mensagem curta + link para material.

**Eventos:**
- RD Summit, Web Summit Rio, Afya Summit (saúde), feiras setoriais DF.
- Brindes inteligentes: cartão com QR code para vídeo Loom de 90s com case.

### 8.2. Inbound e conteúdo

**Estratégia de 3 camadas:**

1. **Blog SEO (auton.com.br/blog):** 2 posts/semana respondendo dores reais. Palavras-chave long-tail tipo: *“como automatizar cadastro de paciente em clínica”*, *“n8n vs Zapier para PME brasileira”*.
2. **LinkedIn pessoal (Carlos + PH):** 3 posts/semana cada. Mix: case (40%), opinião técnica (30%), bastidores (20%), promoção direta (10%).
3. **YouTube/TikTok (curto):** 1 vídeo/semana mostrando automação rodando. Formato “antes x depois”.

**Lead magnets:**
- “Checklist: 30 processos que você pode automatizar na sua PME hoje.”
- “Calculadora: quanto sua empresa está perdendo por semana em tarefa manual.”
- “Template grátis n8n: triagem de leads WhatsApp.”

**Cases:**
- Todo cliente (com autorização) vira case público em 60 dias.
- Formato: problema → solução → números (horas economizadas, ROI).
- Publicar em blog + LinkedIn + e-mail marketing.

### 8.3. Onde encontrar PMEs dispostas a pagar

| Nicho | Por que compra | Onde achar |
|---|---|---|
| **Clínicas (médicas, odonto, fisio)** | Dor real com agendamento/confirmação, WhatsApp explodindo | Grupos FB/WhatsApp de gestores; Doctoralia parceiros |
| **Escritórios de advocacia pequenos/médios** | Processam muito documento repetitivo | OAB seccionais; grupos LinkedIn |
| **Imobiliárias** | Leads chegam fragmentados por portal | Imovelweb, Viva Real, Zap parceiros |
| **E-commerce PME** | Omnichannel, estoque, SAC | Comunidades Nuvemshop, Yampi |
| **Contadores e escritórios contábeis** | Adoram automação (ironic but true) | CRC-DF, eventos Thomson Reuters |
| **Construtoras médias** | Gestão de obra e relatórios | SindusCon-DF |
| **Indústrias pequenas** | Cotação, pedido, NFe | FIBRA-DF |
| **Franquias** | Padronização entre unidades | ABF, eventos franchising |
| **Agronegócio CO** | Logística, cotação de grãos, WhatsApp com motoristas | Leverage do [[GraoHub]]! |

**Vantagem Auton em Brasília:** governo + consultorias de serviço = alta densidade de PME administrativa.

### 8.4. Como abordar o decisor certo

**Regra:** o decisor numa PME é o **dono** (até 30 func) ou **diretor/sócio de operações** (30+ func). Financeiro pode vetar mas raramente compra. Gerentes intermediários são ótimos para introduzir a conversa mas não fecham.

Ordem:
1. Identificar dono via Reclame Aqui, LinkedIn, Econodata.
2. Conectar primeiro com **gerente operacional ou de TI** — mais acessível, aliado natural.
3. Pedir apresentação ao dono com uma frase de valor clara.
4. Apresentação ao dono em 20 min máximo. Máximo 3 slides + demo ao vivo.

### 8.5. Script de primeira abordagem

**LinkedIn (após conectar):**
> "Oi [Nome], obrigado por aceitar! Vi que você toca a [Empresa X] e o setor de [segmento] tem demandado muito das equipes de operação. A gente tem ajudado PMEs similares a automatizar processos tipo [dor específica], economizando em média [X] horas por semana. Posso mandar um mini-case de 2 minutos do nosso trabalho com a [empresa parecida]? Se fizer sentido, marco 15 min pra gente trocar ideia."

**Cold email:**
> **Assunto:** 20h/semana que a [Empresa] pode recuperar
>
> Oi [Nome],
>
> Sou Carlos, da Auton. A gente constrói automações para PMEs usando n8n + IA. Em 30 dias, um cliente no seu segmento economizou 22h/semana em [processo específico] — e pagou o investimento no primeiro mês.
>
> Topa 15 min pra eu mostrar como isso funcionaria na [Empresa]? Pode ser [dia/horário sugerido]?
>
> Abraço,
> Carlos Wall — Auton · auton.com.br

**WhatsApp (após opt-in):**
> "Oi [Nome], aqui é o Carlos da Auton (conversei com você no [contexto]). Separei um vídeo de 90s mostrando uma automação similar ao que seria pra [Empresa]. Manda 🔥 se quiser receber!"

### 8.6. Como fechar o primeiro cliente sem portfólio

1. **Caso âncora (pro-bono ou 50% off):** abordar 3 empresas conhecidas (amigos de família, parceiros do GraoHub, contatos da [[Pedro Henrique]]) com proposta: “primeiro mês grátis + 50% off setup em troca de case público”. Objetivo: 1 sim.
2. **Prova técnica em público:** antes de vender, postar 2-3 automações funcionando no LinkedIn com vídeo. Isso substitui portfólio nos primeiros 30 dias.
3. **Usar o GraoHub como case real.** A Auton tem, desde o dia 1, um cliente interno (o próprio GraoHub). Publicar isso.
4. **Garantia agressiva no pitch:** “Se em 30 dias a automação não economizar 15h/semana, devolvemos 100%.” Remove fricção.
5. **Desconto por ousadia:** primeiros 3 clientes ganham 30% off vitalícios — vira embaixador e case.

### 8.7. Indicação e retenção

**Programa de indicação:**
- 10% do 1º ano de mensalidade do cliente indicado como comissão em cash ou crédito.
- Landing page `auton.com.br/indique` com formulário simples.
- Após cada projeto bem-sucedido, pedir 2 indicações na QBR.

**Retenção:**
- **QBR trimestral obrigatória** com cada cliente (30-45 min).
- **Sugestões proativas** a cada 60 dias: "vimos que podemos automatizar X também por Y/mês."
- **Conteúdo exclusivo:** newsletter mensal "Auton Signals" com tendências do setor do cliente.
- **Eventos de clientes:** almoço/happy hour semestral em Brasília com os clientes — cria comunidade.

> [!tip] Ação imediata — Seção 8
> 1. **Hoje:** listar 20 PMEs conhecidas em `1-Projetos/Auton - Pipeline.base` com colunas: empresa, contato, status, último toque.
> 2. **Hoje:** contatar 3 conhecidos de família/CEUB/BB com a oferta pro-bono — objetivo: 1 sim até o fim da semana.
> 3. **Esta semana:** publicar o primeiro post no LinkedIn anunciando a Auton, com vídeo de 60s de uma automação rodando.

---

## 9. Portfólio e Posicionamento

### 9.1. Construir portfólio do zero

**Estratégia 4×P do portfólio inicial:**

1. **Próprios (dogfooding Auton):** 2-3 automações internas publicadas (ex: pipeline de vendas com notificação Discord; geração semanal de relatório; triagem do inbox comercial).
2. **Próximos (amigos e família):** 1-2 automações pequenas de graça para empresas de conhecidos (com permissão de publicar como case).
3. **Pro-bono estratégico:** 1 ONG ou causa (economia de horas administrativas para entidade social). Gera goodwill e case humanizado.
4. **Protótipos (showcase):** 3-5 automações fictícias em indústrias-alvo, mostradas em vídeo de 2 min. Ex: "Clínica X — triagem WhatsApp"; "Imobiliária Y — leads unificados"; "E-commerce Z — recuperação de carrinho automática".

### 9.2. Nichos com maior potencial

| Nicho | Dor central | Automação típica | Ticket médio |
|---|---|---|---|
| **Clínicas (saúde)** | No-show, confirmação, prontuário | Confirmação automática WhatsApp + IA triagem | R$ 1.500-3.000 MRR |
| **Escritórios advocacia** | Cadastro processo, documentos, cobrança | Parser documento + integração CRM + cobrança | R$ 2.000-4.000 MRR |
| **Imobiliárias** | Leads de vários portais, resposta lenta | Consolidação leads + resposta IA + distribuição | R$ 1.500-3.500 MRR |
| **E-commerce PME** | SAC omnichannel, estoque, logística | WhatsApp IA + integração Tray/Nuvemshop + ERP | R$ 2.000-5.000 MRR |
| **Contadores** | Onboarding cliente, coleta documento, alertas fiscais | Portal de coleta + parser + alertas | R$ 1.500-3.500 MRR |
| **Indústria leve / atacado** | Cotação, pedido, NF, cobrança | Fluxo cotação → pedido → NF → WhatsApp | R$ 3.000-6.000 MRR |
| **Agronegócio** | Logística, preços, motoristas | WhatsApp IA + integração cotação + rota | R$ 3.000-6.000 MRR (ponte c/ [[GraoHub]]) |
| **Educação (cursos, escolas)** | Matrícula, cobrança, engajamento aluno | Matrícula automática + cobrança + engajamento | R$ 1.500-3.500 MRR |

### 9.3. Precificação — por projeto, hora ou recorrência?

**Recomendação Auton:** **modelo híbrido** — setup (one-shot) + mensalidade (recorrência). Raramente por hora.

**Por que:**
- **Por hora (R$ 180-250/h):** bom só para ajustes avulsos e overflow. Penaliza quem é bom/rápido.
- **Por projeto fechado:** bom para setup inicial — cliente tem orçamento previsível.
- **Por recorrência (MRR):** ouro puro — estabilidade financeira, alinha incentivos a longo prazo.

**Quando cobrar como recorrência:**
- Há hospedagem contínua.
- Há ajustes/evolução esperados mensalmente.
- Há SLA e suporte.

**Quando cobrar só projeto:**
- Entrega one-shot sem manutenção (raro e desaconselhado).
- Cliente pequeno que rejeita mensalidade (ainda assim: cobrar “mensalidade opcional de manutenção R$ 400/mês”).

### 9.4. Pacotes sugeridos

#### Pacote **Start** — R$ 2.500 setup + R$ 997/mês

Para: microempresas, autônomos estruturados, primeiras automações.

Inclui:
- 1 fluxo principal (ex: triagem WhatsApp + resposta IA).
- 1 integração secundária (ex: CRM ou Google Sheets).
- Hospedagem no n8n compartilhado da Auton.
- Até 3h/mês de ajustes.
- SLA 1 dia útil (e-mail).
- Relatório mensal.
- Claude Haiku incluído (até 20k req/mês).

#### Pacote **Pro** — R$ 5.000 setup + R$ 2.497/mês

Para: PMEs 10-50 funcionários.

Inclui tudo do Start, mais:
- Até 3 fluxos principais integrados.
- 4 integrações (CRM, ERP, WhatsApp, financeiro).
- VPS dedicada ou partição isolada.
- Até 8h/mês de ajustes.
- SLA 4h úteis (WhatsApp).
- QBR trimestral.
- Dashboard customizado.
- Claude Sonnet incluído (até 50k req/mês).

#### Pacote **Enterprise** — R$ 12.000 setup + R$ 4.997/mês (ou mais)

Para: PMEs 50-200 funcionários e casos com alto volume.

Inclui tudo do Pro, mais:
- Fluxos sob demanda (sem limite estrito).
- Integrações customizadas (ERP proprietário, APIs privadas).
- VPS dedicada + ambiente staging.
- Até 20h/mês.
- SLA 1h útil (WhatsApp + on-call em crítico).
- Gerente de conta dedicado.
- Auditoria LGPD incluída.
- Claude Opus sob demanda.
- Treinamento in-company.

#### Add-ons

| Item | Preço |
|---|---|
| Novo fluxo adicional | R$ 800-2.500 one-shot |
| VPS dedicada extra | R$ 300-800/mês |
| Ambiente de staging | R$ 300/mês |
| Treinamento extra | R$ 400/hora |
| Integração customizada complexa | orçamento |
| Auditoria de LGPD dos fluxos | R$ 2.500 |
| Consultoria de processos (horas) | R$ 250/h |

### 9.5. Posicionamento de marca

**Tagline principal:**
*"Automações que pensam."*

**Taglines alternativas:**
- *"Sua PME no piloto automático."*
- *"IA que pensa em português."*
- *"Horas devolvidas, resultados entregues."*

**Tom de voz:** direto, técnico mas acessível, pouco inglês, exemplos concretos. Não vende "transformação digital" — vende "20 horas/semana de volta".

**Visual:** paleta sóbria (preto/branco + 1 cor de destaque, tipicamente azul elétrico ou verde-cibernético), ilustrações técnicas tipo blueprint, tipografia sans-serif moderna (Inter/Geist).

> [!tip] Ação imediata — Seção 9
> 1. **Hoje:** registrar no vault `1-Projetos/Auton - Pacotes.md` os 3 pacotes com exatamente esses valores como baseline.
> 2. **Hoje:** gravar 3 vídeos Loom de 90s mostrando protótipos para 3 nichos diferentes — virar portfólio visual imediato.
> 3. **Esta semana:** escrever 1 case fictício detalhado para cada pacote (Start, Pro, Enterprise) que sirva como template de proposta.

---

## 10. Previsões e Tendências Futuras

### 10.1. Tendências de automação e IA para PMEs no Brasil até 2027

1. **Agentes autônomos (não só fluxos lineares).** Até 2026, os "AI agents" vão virar commodity: mini-equipes de IA que executam tarefas com múltiplos passos. n8n já tem nodes de agente; Langflow, CrewAI, AutoGen ganham tração. Cliente vai querer "um agente de vendas" ou "um SDR IA", não "um fluxo".
2. **WhatsApp como sistema operacional.** Meta vai continuar abrindo WhatsApp Business API; PMEs vão centralizar 80% da operação nele. Quem domina WhatsApp + IA ganha o mercado.
3. **Vibe-coding e ferramentas low-code com IA.** Bolt, Lovable, v0, Supabase Studio, Windsurf — criar app em 1 semana vai virar padrão. A Auton precisa se posicionar como quem **integra e opera**, não como quem só constrói.
4. **LGPD + IA soberana.** Vai haver pressão crescente por IA self-hosted (Llama, Qwen) e dados em território nacional. Auton aproveita oferecendo "IA em VPS brasileira".
5. **Automação voltada para compliance.** Reforma tributária 2026-2027 vai obrigar PMEs a ajustarem fluxo fiscal — oportunidade gigante de projetos.
6. **Observabilidade dos fluxos.** Clientes vão exigir dashboards em tempo real de suas automações — quem não entrega, perde.
7. **Marketplace de templates.** Templates de fluxos n8n serão comercializáveis (pense "Shopify App Store" para automação).

### 10.2. Riscos e ameaças

| Risco | Nível | Mitigação |
|---|---|---|
| **Comoditização (qualquer um monta n8n)** | Alto | Vender resultado, não ferramenta. Guardar IP em templates próprios. Relação profunda com cliente. |
| **OpenAI/Anthropic construindo agentes de PME direto** | Médio | Posicionar-se como "camada humana + localização BR + relação" |
| **Zapier/Make lançando versão BR agressiva** | Médio | Self-hosted + IA embarcada como diferencial |
| **Grandes consultorias descendo para PME** | Médio | Agilidade, preço, transparência |
| **Crise macro / recessão** | Médio | Manter ticket acessível + provar ROI; ter mix de clientes resilientes (saúde, jurídico) |
| **Cliente aprende e internaliza** | Alto | Venda em camadas: sempre sugerir próxima automação; vira parceiro de longo prazo |
| **Dependência de 1-2 clientes grandes** | Alto | Nenhum cliente > 20% da receita |
| **Regulação pesada de IA (AI Act BR)** | Baixo-Médio | Ficar atento; modelo self-hosted ajuda; auditoria clara |
| **Carlos ou PH saindo da operação** | Médio | Documentação robusta; bus factor mínimo 2 em cada função |
| **API de Claude mudando preço ou disponibilidade** | Médio | Manter stack multi-modelo (Anthropic + OpenAI + Llama) |

### 10.3. Como se manter relevante

1. **Dia 1 de toda semana:** 1h lendo sobre IA/automação (Ben's Bites, Latent Space, Anthropic News, Exame IA).
2. **Dogfooding agressivo:** cada novo padrão da indústria, Auton testa em si mesma em 30 dias.
3. **Comunidade de prática:** Auton lidera meetup Brasília mensal de automação/IA (rapidamente vira autoridade local).
4. **Publicar aprendizados:** 1 post/semana por sócio no LinkedIn com aprendizado real. 1 artigo/mês mais profundo no blog.
5. **Parcerias técnicas:** virar parceiro oficial de n8n, Supabase, Anthropic (conforme programas evoluem). Crachá de autoridade.
6. **Aprendizado em profundidade:** 1 curso técnico sério/ano (sistemas distribuídos, ML, engenharia de software).
7. **Conhecimento compartilhado no vault Auton:** todo aprendizado vira nota — memória organizacional cumulativa é vantagem competitiva brutal.

### 10.4. Expansão futura

#### Fase 1: Serviço puro (mês 1-18)
Foco em entrega de automações. Não desvia energia para nada mais.

#### Fase 2: Produtização de templates (mês 18-30)
- **Marketplace interno:** templates n8n vendidos avulsos (R$ 200-800 cada) ou empacotados (R$ 1.500-5.000 bundle por setor).
- **Assinatura de templates atualizados:** R$ 97/mês para PMEs que querem DIY mas com qualidade Auton.

#### Fase 3: SaaS verticalizado (mês 24-36+)
Criar um produto próprio a partir dos padrões mais repetidos. Exemplos candidatos:
- **AutonDesk:** atendimento WhatsApp IA vertical para clínicas. R$ 197-497/mês. Mercado estimado: dezenas de milhares de clínicas no Brasil.
- **AutonLeads:** CRM-lite com triagem IA para PMEs que acham HubSpot caro/complexo.
- **AutonGrão (com [[GraoHub]]):** plataforma agro com automações pré-embutidas.

**Modelo:** o SaaS gera MRR sem serviço humano — margem de 80%+. A agência continua como motor de aquisição e validação.

#### Fase 4: Academia Auton (mês 18-36+)
- **Curso de n8n + Claude aplicado para PMEs** (R$ 497-1.497).
- **Mentoria em grupo** (R$ 997/mês para profissionais iniciando).
- **Certificação Auton** para freelancers — vira pipeline de contratação.
- Receita complementar e geração de leads orgânicos (alunos viram clientes ou indicam).

#### Fase 5: Expansão geográfica (mês 36+)
- Sair de Brasília para São Paulo, Goiânia, Curitiba.
- Modelo de franquia leve ou rede de "Auton Partners" licenciados.

#### Parcerias estratégicas sugeridas
- **Contadores e contabilidades digitais** (indicação mútua).
- **Agências de marketing** (complemento natural — eles fazem aquisição, Auton opera).
- **Integradores de ERP (Bling, Omie, Conta Azul).**
- **Distribuidores regionais do agronegócio** (via [[GraoHub]]).
- **Hubs de empreendedorismo:** Sebrae, ACE Brasília, Startse, Cubo (SP).

> [!tip] Ação imediata — Seção 10
> 1. **Hoje:** criar `3-Recursos/Auton - Radar de Tendências.md` com links dos 5 canais a monitorar semanalmente.
> 2. **Hoje:** planejar com [[Pedro Henrique]] o primeiro meetup Auton em Brasília para daqui a 90 dias (custo ≈ R$ 0, via coworking parceiro).
> 3. **Esta semana:** listar 3 candidatos a SaaS verticalizado com base nas dores que Carlos e PH já viram — guardar em backlog para revisar trimestralmente.

---

## Anexo A — Checklist dos primeiros 30 dias

- [ ] Definir razão social e divisão societária com [[Pedro Henrique]]
- [ ] Reservar nome na Junta Comercial do DF
- [ ] Contratar Contabilizei e iniciar abertura
- [ ] Registrar domínios: `auton.com.br` e `auton.ai`
- [ ] Criar contas (Hetzner, Cloudflare, Anthropic Console, GitHub org, Google Workspace)
- [ ] Subir VPS + n8n + Postgres + Traefik
- [ ] Publicar landing page mínima viável
- [ ] Abrir conta PJ (Cora)
- [ ] Emitir primeira NF (mesmo que simbólica) para testar fluxo fiscal
- [ ] Definir 3 pacotes e precificação oficial
- [ ] Escrever e revisar contrato, ANS, TAP
- [ ] Listar 20 primeiros prospects e começar outreach
- [ ] Gravar 3 Looms de portfólio
- [ ] Publicar anúncio de lançamento no LinkedIn
- [ ] Fechar 1º cliente (pode ser pro-bono) — meta do dia 30

## Anexo B — Indicadores-chave a acompanhar

| Indicador | Frequência | Meta mês 6 | Meta mês 12 |
|---|---|---|---|
| MRR | Semanal | R$ 9.000 | R$ 24.000 |
| Clientes ativos | Semanal | 5 | 12 |
| Churn mensal | Mensal | ≤ 8% | ≤ 5% |
| NPS | Trimestral | ≥ 8 | ≥ 9 |
| Leads qualificados/mês | Semanal | 20 | 50 |
| Taxa de conversão lead→cliente | Mensal | 5% | 10% |
| Ticket médio MRR | Mensal | R$ 1.800 | R$ 2.000 |
| Horas economizadas/cliente/mês | Mensal | 50h | 80h |
| Uptime médio fluxos | Semanal | 99% | 99,5% |
| Margem operacional | Mensal | 30% | 50% |
| Saldo em caixa | Semanal | ≥ 3 meses custo | ≥ 6 meses custo |

## Anexo C — Links úteis internos ao vault

- [[Auton]] — nota-mãe do projeto
- [[Pedro Henrique]] — sócio
- [[GraoHub]] — case âncora paralelo
- [[Lucas Wall]] — irmão, potencial consultor técnico informal (Ciência de Dados)
- [[Filipe Teodoro]] — cunhado, área de Dados — potencial parceiro/freelancer
- `3-Recursos/Pessoal/Setup - Acer Predator Helios Neo 16S.md` — setup técnico pessoal
- `2-Areas/Trabalho & Carreira.md` — contexto carreira
- `2-Areas/Finanças.md` — impacto financeiro pessoal

---

> [!important] Documento vivo
> Este guia **não é final** — é o ponto de partida. Atualizar trimestralmente com aprendizados reais, ajustar números conforme dados concretos, e migrar seções maduras para runbooks dedicados no vault da Auton quando ele existir.

> [!faq]- Quem pode editar este documento?
> Carlos e [[Pedro Henrique]]. Qualquer alteração de estratégia (preços, posicionamento, tier) exige decisão formal registrada na seção de decisões no `Auton Vault`.

> [!faq]- Como este guia se relaciona com [[Auton]] (nota-mãe)?
> A nota [[Auton]] continua sendo o painel de controle tático (status, reuniões, pendências). Este guia é o **plano estratégico de referência** — atualizado com menor frequência, mas de maior profundidade.
