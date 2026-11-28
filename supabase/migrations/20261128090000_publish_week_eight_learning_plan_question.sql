update public.project_weeks
set question_zh = '既然英文有這麼多分類，你們覺得如果要建立一份自己獨特的學習計劃，要怎麼學習？',
    question_en = 'Since English has so many categories, how would you create and follow your own distinctive learning plan?'
where week_number = 8
  and title_zh = '英文語言學';
