/* Write your T-SQL query statement below */
SELECT author_id as id FROM dbo.Views WHERE author_id = viewer_id GROUP BY author_id ORDER BY id ASC;