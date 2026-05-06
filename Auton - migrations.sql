-- ============================================================
-- AUTON — Supabase Migrations v1.0 (MVP)
-- Rodar no SQL Editor do Supabase: https://app.supabase.com
-- ============================================================

-- ============================================================
-- EXTENSÕES
-- ============================================================
CREATE EXTENSION IF NOT EXISTS "pgcrypto";


-- ============================================================
-- TABELA: clinics
-- Clínicas cadastradas no sistema
-- ============================================================
CREATE TABLE IF NOT EXISTS clinics (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name            TEXT NOT NULL,
  whatsapp_number TEXT NOT NULL UNIQUE,
  services        JSONB NOT NULL DEFAULT '["Consulta", "Retorno", "Exame"]',
  working_hours   JSONB NOT NULL DEFAULT '{"seg-sex": "08:00-18:00", "sab": "08:00-12:00"}',
  active          BOOLEAN NOT NULL DEFAULT true,
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

COMMENT ON TABLE clinics IS 'Clínicas cadastradas na plataforma Auton';


-- ============================================================
-- TABELA: patients
-- Pacientes de cada clínica
-- ============================================================
CREATE TABLE IF NOT EXISTS patients (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id   UUID NOT NULL REFERENCES clinics(id) ON DELETE CASCADE,
  name        TEXT,
  phone       TEXT NOT NULL,
  last_visit  DATE,
  status      TEXT NOT NULL DEFAULT 'ativo' CHECK (status IN ('ativo', 'inativo')),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (clinic_id, phone)
);

CREATE INDEX IF NOT EXISTS idx_patients_phone     ON patients (phone);
CREATE INDEX IF NOT EXISTS idx_patients_clinic_id ON patients (clinic_id);

COMMENT ON TABLE patients IS 'Pacientes vinculados a cada clínica';


-- ============================================================
-- TABELA: slots
-- Agenda de horários disponíveis da clínica
-- ============================================================
CREATE TABLE IF NOT EXISTS slots (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id     UUID NOT NULL REFERENCES clinics(id) ON DELETE CASCADE,
  date          DATE NOT NULL,
  time          TIME NOT NULL,
  duration_min  INT NOT NULL DEFAULT 30,
  is_available  BOOLEAN NOT NULL DEFAULT true,
  UNIQUE (clinic_id, date, time)
);

CREATE INDEX IF NOT EXISTS idx_slots_clinic_date ON slots (clinic_id, date, is_available);

COMMENT ON TABLE slots IS 'Slots de horário disponíveis por clínica';


-- ============================================================
-- TABELA: appointments
-- Agendamentos realizados
-- ============================================================
CREATE TABLE IF NOT EXISTS appointments (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id   UUID NOT NULL REFERENCES clinics(id) ON DELETE CASCADE,
  patient_id  UUID NOT NULL REFERENCES patients(id) ON DELETE CASCADE,
  slot_id     UUID NOT NULL REFERENCES slots(id) ON DELETE RESTRICT,
  service     TEXT,
  status      TEXT NOT NULL DEFAULT 'agendado'
                CHECK (status IN ('agendado', 'lembrete_enviado', 'confirmado', 'cancelado', 'realizado')),
  notes       TEXT,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_appointments_clinic_id   ON appointments (clinic_id);
CREATE INDEX IF NOT EXISTS idx_appointments_patient_id  ON appointments (patient_id);
CREATE INDEX IF NOT EXISTS idx_appointments_status      ON appointments (status);

COMMENT ON TABLE appointments IS 'Agendamentos criados pelo bot';


-- ============================================================
-- TABELA: conversations
-- Memória de estado do bot por paciente / número
-- ============================================================
CREATE TABLE IF NOT EXISTS conversations (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  clinic_id     UUID NOT NULL REFERENCES clinics(id) ON DELETE CASCADE,
  patient_phone TEXT NOT NULL,
  state         TEXT NOT NULL DEFAULT 'idle'
                  CHECK (state IN ('idle', 'identifying', 'scheduling', 'confirming', 'cancelled')),
  context       JSONB NOT NULL DEFAULT '{}',
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT now(),
  UNIQUE (clinic_id, patient_phone)
);

CREATE INDEX IF NOT EXISTS idx_conversations_phone ON conversations (patient_phone);

COMMENT ON TABLE conversations IS 'Estado atual de cada conversa ativa no bot';


-- ============================================================
-- FUNÇÃO: liberar slot ao cancelar appointment
-- ============================================================
CREATE OR REPLACE FUNCTION release_slot_on_cancel()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
  IF NEW.status = 'cancelado' AND OLD.status != 'cancelado' THEN
    UPDATE slots SET is_available = true WHERE id = NEW.slot_id;
  END IF;
  RETURN NEW;
END;
$$;

CREATE TRIGGER trg_release_slot_on_cancel
  AFTER UPDATE ON appointments
  FOR EACH ROW
  EXECUTE FUNCTION release_slot_on_cancel();


-- ============================================================
-- FUNÇÃO: updated_at automático em conversations
-- ============================================================
CREATE OR REPLACE FUNCTION update_conversations_timestamp()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE TRIGGER trg_conversations_updated_at
  BEFORE UPDATE ON conversations
  FOR EACH ROW
  EXECUTE FUNCTION update_conversations_timestamp();


-- ============================================================
-- RLS — Row Level Security
-- Habilitar para produção (ajuste conforme necessidade)
-- ============================================================
ALTER TABLE clinics       ENABLE ROW LEVEL SECURITY;
ALTER TABLE patients      ENABLE ROW LEVEL SECURITY;
ALTER TABLE slots         ENABLE ROW LEVEL SECURITY;
ALTER TABLE appointments  ENABLE ROW LEVEL SECURITY;
ALTER TABLE conversations ENABLE ROW LEVEL SECURITY;

-- Policy: service role tem acesso total (N8N usa service role key)
CREATE POLICY "service_role_all" ON clinics       FOR ALL TO service_role USING (true) WITH CHECK (true);
CREATE POLICY "service_role_all" ON patients      FOR ALL TO service_role USING (true) WITH CHECK (true);
CREATE POLICY "service_role_all" ON slots         FOR ALL TO service_role USING (true) WITH CHECK (true);
CREATE POLICY "service_role_all" ON appointments  FOR ALL TO service_role USING (true) WITH CHECK (true);
CREATE POLICY "service_role_all" ON conversations FOR ALL TO service_role USING (true) WITH CHECK (true);


-- ============================================================
-- SEED: clínica de teste (piloto)
-- ============================================================
INSERT INTO clinics (name, whatsapp_number, services, working_hours)
VALUES (
  'Clínica Piloto Auton',
  '5561999990000',
  '["Consulta clínica", "Retorno", "Exame laboratorial"]',
  '{"seg-sex": "08:00-18:00", "sab": "08:00-12:00"}'
)
ON CONFLICT DO NOTHING;

-- Seed de slots para os próximos 7 dias (seg-sex, 08h-17h, slots de 30min)
DO $$
DECLARE
  clinic_uuid UUID;
  d DATE;
  h TIME;
BEGIN
  SELECT id INTO clinic_uuid FROM clinics WHERE name = 'Clínica Piloto Auton' LIMIT 1;

  FOR i IN 0..6 LOOP
    d := CURRENT_DATE + i;
    -- Pular fins de semana
    IF EXTRACT(DOW FROM d) IN (0, 6) THEN CONTINUE; END IF;

    FOR h IN SELECT generate_series(
      '08:00'::TIME,
      '17:00'::TIME,
      '30 minutes'::INTERVAL
    )::TIME LOOP
      INSERT INTO slots (clinic_id, date, time, duration_min)
      VALUES (clinic_uuid, d, h, 30)
      ON CONFLICT DO NOTHING;
    END LOOP;
  END LOOP;
END;
$$;

-- ============================================================
-- FIM DAS MIGRATIONS
-- ============================================================
