update public.project_weeks
set status = 'closed'
where status = 'active';

insert into public.project_weeks (
  week_number,
  question_number,
  title_zh,
  title_en,
  question_zh,
  question_en,
  assigned_instructor,
  materials,
  status
)
values (
  8,
  1,
  '英文語言學',
  'English Linguistics',
  '如果你創造了一個語言，你要如何讓它像英文一樣成為一個世界語言呢？',
  'If you created a language, how would you help it become a global language like English?',
  'Felix',
  '[]'::jsonb,
  'active'
)
on conflict (week_number) do update
set question_number = excluded.question_number,
    title_zh = excluded.title_zh,
    title_en = excluded.title_en,
    question_zh = excluded.question_zh,
    question_en = excluded.question_en,
    assigned_instructor = excluded.assigned_instructor,
    materials = excluded.materials,
    status = excluded.status;
