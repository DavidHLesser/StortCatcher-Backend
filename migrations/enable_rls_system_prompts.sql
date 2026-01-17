-- Enable Row Level Security on system_prompts table
-- This migration enables RLS and creates policies for the system_prompts table

-- Enable RLS on the table
ALTER TABLE public.system_prompts ENABLE ROW LEVEL SECURITY;

-- Create policy to allow service role full access
-- The service role key is used by the backend to read/write prompts
CREATE POLICY "Allow service role full access to system_prompts"
ON public.system_prompts
FOR ALL
TO service_role
USING (true)
WITH CHECK (true);

-- Optional: Create policy for authenticated users to read prompts
-- Uncomment if you want authenticated users to read prompts via the frontend
-- CREATE POLICY "Allow authenticated users to read system_prompts"
-- ON public.system_prompts
-- FOR SELECT
-- TO authenticated
-- USING (true);

-- Optional: Create policy for specific admin users to update prompts
-- Uncomment and modify if you have an admin interface
-- CREATE POLICY "Allow admin users to update system_prompts"
-- ON public.system_prompts
-- FOR ALL
-- TO authenticated
-- USING (auth.jwt() ->> 'email' = 'admin@example.com')
-- WITH CHECK (auth.jwt() ->> 'email' = 'admin@example.com');
