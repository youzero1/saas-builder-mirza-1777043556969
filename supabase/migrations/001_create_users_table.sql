-- Run this SQL in your Supabase SQL Editor or via the Database panel in Summon.
-- Creates the users table with appropriate columns and RLS policies.

CREATE TABLE IF NOT EXISTS public.users (
  id          uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name        text NOT NULL,
  email       text NOT NULL UNIQUE,
  role        text NOT NULL DEFAULT 'member' CHECK (role IN ('admin', 'member', 'viewer')),
  created_at  timestamptz NOT NULL DEFAULT now(),
  updated_at  timestamptz NOT NULL DEFAULT now()
);

-- Enable Row Level Security
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

-- Allow anonymous reads (public listing)
CREATE POLICY "users_anon_select"
  ON public.users
  FOR SELECT
  TO anon
  USING (true);

-- Allow anonymous inserts (no auth required for this SaaS at this stage)
CREATE POLICY "users_anon_insert"
  ON public.users
  FOR INSERT
  TO anon
  WITH CHECK (true);

-- Allow anonymous updates
CREATE POLICY "users_anon_update"
  ON public.users
  FOR UPDATE
  TO anon
  USING (true)
  WITH CHECK (true);

-- Allow anonymous deletes
CREATE POLICY "users_anon_delete"
  ON public.users
  FOR DELETE
  TO anon
  USING (true);

-- Auto-update updated_at on row changes
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS trigger LANGUAGE plpgsql AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

CREATE TRIGGER users_updated_at
  BEFORE UPDATE ON public.users
  FOR EACH ROW EXECUTE FUNCTION public.set_updated_at();
