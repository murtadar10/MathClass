-- v9: درجات شهرية (الفصل الأول 3 أشهر، الفصل الثاني شهران)
alter table sgrades drop constraint if exists sgrades_comp_check;
alter table sgrades add constraint sgrades_comp_check
  check (comp ~ '^(w|p|a|h|c|b)[1-3]$' or comp in ('part','att','hw','clean','beh','mid','fin','fin2','note'));
alter table semesters add column if not exists months jsonb;  -- [{"f":"2026-10-01","t":"2026-10-31"},...]
