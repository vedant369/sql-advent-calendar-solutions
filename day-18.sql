-- SQL Advent Calendar - Day 18
-- Title: 12 Days of Data - Progress Tracking
-- Difficulty: hard
--
-- Question:
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--
-- Over the 12 days of her data challenge, Data Dawn tracked her daily quiz scores across different subjects. Can you find each subject's first and last recorded score to see how much she improved?
--

-- Table Schema:
-- Table: daily_quiz_scores
--   subject: VARCHAR
--   quiz_date: DATE
--   score: INTEGER
--

-- My Solution:

select subject,
          min(quiz_date) as first_date,
          max(quiz_date) as last_date,
          (select score from daily_quiz_scores d1
            where d1.subject=d.subject
            order by quiz_date ASC
            limit 1 ) as first_score,
          (select score from daily_quiz_scores d2
            where d2.subject=d.subject
            order by quiz_date DESC
            limit 1) as last_score
from daily_quiz_scores d
group by subject
