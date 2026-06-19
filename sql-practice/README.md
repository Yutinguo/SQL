# SQL Day 1 - Job Analysis Review

目标：用 SQL 复习岗位数据分析，巩固数据分析面试最常用的基础能力。

今天复习了 6 件事：

1. `SELECT`：取哪些列
2. `WHERE`：筛选哪些行
3. `ORDER BY`：排序
4. `LIMIT`：只看前几条
5. `GROUP BY`：分组统计
6. `JOIN`：把多张表连起来

## 启动

在 PowerShell 里运行：

```powershell
sqlite3 sql-practice\jobs.db
```

进入 SQLite 后，可以执行：

```sql
.headers on
.mode column
SELECT * FROM jobs LIMIT 5;
```

退出：

```sql
.quit
```

## 表结构

- `companies`: 公司信息
- `jobs`: 岗位信息
- `applications`: 投递记录

## 复习顺序

先看 `lesson-01.sql`，跟着一条一条运行。
