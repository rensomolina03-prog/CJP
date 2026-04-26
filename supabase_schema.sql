-- SQL Schema for Supabase

-- 1. Sedes Table
CREATE TABLE sedes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre TEXT NOT NULL,
  ubicacion TEXT,
  "creadoEn" TIMESTAMPTZ DEFAULT now()
);

-- 2. Usuarios Table
CREATE TABLE usuarios (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  nombre TEXT NOT NULL,
  cedula TEXT NOT NULL,
  usuario TEXT UNIQUE NOT NULL,
  password TEXT NOT NULL,
  cargo TEXT NOT NULL CHECK (cargo IN ('superadmin', 'admin', 'alguacil')),
  "sedeId" UUID REFERENCES sedes(id) ON DELETE SET NULL,
  "creadoEn" TIMESTAMPTZ DEFAULT now()
);

-- 3. Reportes Table
CREATE TABLE reportes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  fecha DATE NOT NULL,
  expediente TEXT NOT NULL,
  tribunal TEXT NOT NULL,
  sala TEXT,
  juez TEXT,
  secretaria TEXT,
  fiscal TEXT,
  defensa TEXT,
  "tipoDefensa" TEXT,
  "tipoAudiencia" TEXT,
  "horaInicio" TIME,
  "horaCierre" TIME,
  "proximaFecha" DATE,
  conclusion TEXT,
  acusados TEXT[] DEFAULT '{}',
  "situacionAcusado" TEXT,
  victimas TEXT[] DEFAULT '{}',
  obs TEXT,
  "sedeId" UUID REFERENCES sedes(id) ON DELETE CASCADE,
  "creadoPor" UUID REFERENCES usuarios(id) ON DELETE SET NULL,
  "creadoEn" TIMESTAMPTZ DEFAULT now(),
  tipo TEXT
);

-- 4. Listas Table
CREATE TABLE listas (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  "sedeId" UUID REFERENCES sedes(id) ON DELETE CASCADE,
  tribunales TEXT[] DEFAULT '{}',
  jueces TEXT[] DEFAULT '{}',
  fiscalias TEXT[] DEFAULT '{}'
);

-- Enable Row Level Security (RLS) - Optional but recommended
-- For now, we'll keep it simple as requested.
ALTER TABLE sedes ENABLE ROW LEVEL SECURITY;
ALTER TABLE usuarios ENABLE ROW LEVEL SECURITY;
ALTER TABLE reportes ENABLE ROW LEVEL SECURITY;
ALTER TABLE listas ENABLE ROW LEVEL SECURITY;

-- Create policies for public access (for demo purposes, adjust for production)
CREATE POLICY "Public Access" ON sedes FOR ALL USING (true);
CREATE POLICY "Public Access" ON usuarios FOR ALL USING (true);
CREATE POLICY "Public Access" ON reportes FOR ALL USING (true);
CREATE POLICY "Public Access" ON listas FOR ALL USING (true);

-- Insert a default Super Admin (Password: admin123 - in production use hashing)
INSERT INTO usuarios (nombre, cedula, usuario, password, cargo)
VALUES ('Super Administrador', '00000000', 'admin', 'admin123', 'superadmin');
