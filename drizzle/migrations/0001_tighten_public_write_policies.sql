DROP POLICY IF EXISTS "Anyone can create holds" ON public.holds;
DROP POLICY IF EXISTS "Anyone can create customers" ON public.customers;
DROP POLICY IF EXISTS "Service role can insert contact submissions" ON public.contact_submissions;

DROP POLICY IF EXISTS "Anyone can view site settings" ON public.site_settings;
CREATE POLICY "Anyone can view public site settings" ON public.site_settings
  FOR SELECT TO anon, authenticated USING (id IN ('founder_image_url'));

DROP POLICY IF EXISTS "Anyone can view availability blocks" ON public.availability_blocks;
CREATE POLICY "Anyone can view current availability blocks" ON public.availability_blocks
  FOR SELECT TO anon, authenticated USING (end_date >= CURRENT_DATE);

DROP POLICY IF EXISTS "Authenticated users can upload specials images" ON storage.objects;
CREATE POLICY "Admins can upload specials images" ON storage.objects
  FOR INSERT TO authenticated
  WITH CHECK (bucket_id = 'specials' AND public.has_role((select auth.uid()), 'admin'::public.app_role));

DROP POLICY IF EXISTS "Anyone can upload vehicle submission images" ON storage.objects;