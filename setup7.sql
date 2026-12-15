-- للأرشيف (يُشغَّل مرة واحدة عند اعتماد النسخة الجديدة؛ إضافة فقط، لا يغيّر بيانات موجودة)
alter table students add column if not exists archived date;
alter table students add column if not exists arch_note text;
-- عدد المشاركات التي تعطي المشاركة 40 كاملة في الشهر
alter table semesters add column if not exists part_target integer;
