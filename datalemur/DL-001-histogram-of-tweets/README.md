# DL-001 | Histogram of Tweets

🟢 Easy · DataLemur · [▶️ Watch on YouTube](https://youtu.be/3LnB3KapSdY) · [🔗 Problem](https://datalemur.com/questions/sql-histogram-tweets)

---

## 📝 Problem

Build a histogram of tweets posted in 2022: for each number of tweets a user posted that year, find how many users posted exactly that many.

## 🧠 Approach

1. Keep only the tweets posted in 2022, using a date range (`>= 2022-01-01` and `< 2023-01-01`) so the whole of December 31 is included.
2. Count the tweets of each user, inside a CTE (`user_tweets`).
3. Group the CTE by that tweet count, count how many users fall in each bucket, and sort by bucket.

## 💻 Solution

→ [`solution.sql`](solution.sql)

## 🏷️ Key Concepts

`CTE` · `GROUP BY` · `COUNT` · `ORDER BY`

---

⬅️ [Back to DataLemur problems](../)
