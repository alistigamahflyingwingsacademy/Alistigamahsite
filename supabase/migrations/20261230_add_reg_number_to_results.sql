ALTER TABLE public.results
    ADD COLUMN IF NOT EXISTS reg_number text;

UPDATE public.results AS result
SET reg_number = student.reg_number
FROM public.students AS student
WHERE result.student_id = student.id
  AND result.reg_number IS DISTINCT FROM student.reg_number;
