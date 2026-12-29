# LeetCode Solutions

My LeetCode solutions by [Dreath22](https://github.com/Dreath22), organized by study plan.

Each solved problem lives in its own folder. The folder name is the problem ID and slug. Inside, `README.md` holds the problem statement and the `.sql` file holds my solution.

## Study plans

| Plan | Folder | What it is | Progress |
| --- | --- | --- | --- |
| SQL 50 | [sql-50](./sql-50/) | 50 SQL interview problems, solved in T-SQL | 8 / 50 |
| LeetCode 75 | `leetcode-75/` | 75 coding interview problems | No solutions yet |
| 30 Days of Pandas | `30-days-of-pandas/` | Daily pandas problems | No solutions yet |

A plan folder appears only after the first solution for that plan is added. Problems that are not in any plan go to `general/`.

## Solved problems

Current list for SQL 50 (all Easy):

| # | Problem | Solution |
| --- | --- | --- |
| 584 | [Find Customer Referee](https://leetcode.com/problems/find-customer-referee/) | [find-customer-referee.sql](./sql-50/584-find-customer-referee/find-customer-referee.sql) |
| 595 | [Big Countries](https://leetcode.com/problems/big-countries/) | [big-countries.sql](./sql-50/595-big-countries/big-countries.sql) |
| 1153 | [Product Sales Analysis I](https://leetcode.com/problems/product-sales-analysis-i/) | [product-sales-analysis-i.sql](./sql-50/1153-product-sales-analysis-i/product-sales-analysis-i.sql) |
| 1258 | [Article Views I](https://leetcode.com/problems/article-views-i/) | [article-views-i.sql](./sql-50/1258-article-views-i/article-views-i.sql) |
| 1509 | [Replace Employee ID With The Unique Identifier](https://leetcode.com/problems/replace-employee-id-with-the-unique-identifier/) | [replace-employee-id-with-the-unique-identifier.sql](./sql-50/1509-replace-employee-id-with-the-unique-identifier/replace-employee-id-with-the-unique-identifier.sql) |
| 1724 | [Customer Who Visited but Did Not Make Any Transactions](https://leetcode.com/problems/customer-who-visited-but-did-not-make-any-transactions/) | [customer-who-visited-but-did-not-make-any-transactions.sql](./sql-50/1724-customer-who-visited-but-did-not-make-any-transactions/customer-who-visited-but-did-not-make-any-transactions.sql) |
| 1827 | [Invalid Tweets](https://leetcode.com/problems/invalid-tweets/) | [invalid-tweets.sql](./sql-50/1827-invalid-tweets/invalid-tweets.sql) |
| 1908 | [Recyclable and Low Fat Products](https://leetcode.com/problems/recyclable-and-low-fat-products/) | [recyclable-and-low-fat-products.sql](./sql-50/1908-recyclable-and-low-fat-products/recyclable-and-low-fat-products.sql) |

## How this repo works

1. I solve a problem on LeetCode. The LeetSync extension pushes each accepted solution to this repo.
   - It creates a folder named `<problem-id>-<problem-slug>/`.
   - It adds the solution file and a `README.md` with the problem statement.
2. On each push to `main`, the **LeetCode Study Plan Organizer** workflow moves the folder into the correct plan folder.
   - The workflow is `.github/workflows/organize-leetcode.yml`.
   - It reads the plan names and problem titles from `.github/workflows/study_plans.json`.
   - A problem title becomes a slug: lowercase, and each group of non-letter and non-number characters becomes one hyphen. For example, `Friend Requests II: Who Has the Most Friends` becomes `friend-requests-ii-who-has-the-most-friends`.
   - Problems that are not in any plan go to `general/`. If a plan later gets that problem, the next run moves it out of `general/` again.
   - The workflow needs no action from me. You can also run it by hand from the **Actions** tab.
3. The **AI Review** workflow (`.github/workflows/ai-review.yml`) reviews code changes.
   - It calls the shared workflow in [Dreath22/ai-review-hub](https://github.com/Dreath22/ai-review-hub).
   - It runs on pushes, pull requests, and issue comments.
   - Pushes that change only `.github/` files or `.md` files do not start a review.

## Folder layout

```
Leetcode/
├── README.md
├── .github/
│   └── workflows/
│       ├── ai-review.yml          <- AI review workflow
│       ├── organize-leetcode.yml  <- moves new solutions into plan folders
│       └── study_plans.json       <- plan names and problem titles
├── sql-50/
│   ├── 584-find-customer-referee/
│   │   ├── README.md              <- problem statement (from LeetCode)
│   │   └── find-customer-referee.sql
│   └── ...
└── general/                       <- problems not in any study plan (created when needed)
```

## Add a solution

- **Normal way:** submit the accepted solution on LeetCode with LeetSync enabled. The extension pushes it, and the organizer moves it to the correct folder.
- **Manual way:** create a folder `<problem-id>-<slug>` in the repo root. Put the solution file and a `README.md` inside it. Commit and push to `main`. The organizer moves it on the next run.
- Name the solution file `<slug>.sql` for SQL problems, so it matches the folder name.
- Do not edit the problem `README.md` files by hand. They come from LeetCode.

## Add a new study plan

1. Open `.github/workflows/study_plans.json`.
2. Add one entry. Use the plan folder name as the key, and the list of problem titles (or slugs) as the value.
3. Commit and push to `main`. The organizer uses the new plan on the next run.

## Notes

- All SQL solutions currently use the **T-SQL** dialect (Microsoft SQL Server). Pick **MS SQL Server** on LeetCode to run them.
- Folder names start with the LeetCode problem number, so sorting by name also sorts by problem number.
