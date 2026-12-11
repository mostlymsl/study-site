-- شغّل هذا بعد setup.sql (مرة وحدة بس)

-- المحاضرات: عربي + إنقلش
alter table lectures rename column title to title_en;
alter table lectures rename column notes to content_en;
alter table lectures add column title_ar text, add column content_ar text;

-- الكورسات
alter table courses rename column title to title_en;
alter table courses rename column notes to content_en;
alter table courses add column title_ar text, add column content_ar text;

-- الأدوية: الاستخدام + الجرعة + الشرح
alter table drugs rename column name to name_en;
alter table drugs rename column notes to notes_en;
alter table drugs add column name_ar text, add column notes_ar text,
  add column uses_en text, add column uses_ar text,
  add column dose_en text, add column dose_ar text;

-- الأسئلة: الشرح عربي + إنقلش (الأسئلة والخيارات إنقلش)
alter table questions rename column explanation to explanation_en;
alter table questions add column explanation_ar text;

-- الكورسات الثلاثة
insert into courses (title_en, title_ar, content_en, content_ar) values
  ('ACLS', 'ACLS', '', ''),
  ('PALS', 'PALS', '', ''),
  ('BICS', 'BICS', '', '');

-- مخزن الصور (للصور داخل المحاضرات)
insert into storage.buckets (id, name, public) values ('images', 'images', true)
on conflict (id) do nothing;

create policy "admin upload images" on storage.objects
  for all to authenticated
  using (bucket_id = 'images') with check (bucket_id = 'images');
