-- =============================================================
-- DL-001  | Histogram of Tweets | Easy
-- Platform: DataLemur (PostgreSQL)
-- Problem:  https://datalemur.com/questions/sql-histogram-tweets
-- Video:    https://youtu.be/3LnB3KapSdY
-- Repo:     https://github.com/agaboalyazid/sql-practice-lab
-- =============================================================

WITH user_tweets AS (
    SELECT 
        user_id,
        COUNT(tweet_id) AS tweet_count
    FROM tweets
    WHERE tweet_date >= '2022-01-01'
      AND tweet_date < '2023-01-01'
    GROUP BY user_id
)

SELECT 
    tweet_count AS tweet_bucket,
    COUNT(*) AS users_num
FROM user_tweets
GROUP BY tweet_count
ORDER BY tweet_bucket;