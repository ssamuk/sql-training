# SQL training starter (PostgreSQL + Docker + Node.js + TypeScript)

## 1) Start quickly
```bash
npm install
npm run db:up
npm run db:setup
```

This creates a PostgreSQL container, applies schema, and inserts dummy data.

## 2) Project scripts
- `npm run db:up` - start PostgreSQL in Docker
- `npm run db:down` - stop PostgreSQL container
- `npm run db:migrate` - create tables and constraints
- `npm run db:seed` - load dummy relational data
- `npm run db:reset` - recreate schema + reseed
- `npm run typecheck` - TypeScript checks

## 3) Schema overview
- `instructors` -> 1:N -> `courses`
- `students` -> 1:1 -> `profiles`
- `students` <-> N:M <-> `courses` via `enrollments`

Files:
- Schema: `src/schema.sql`
- Seed data: `src/seed.sql`
- SQL practice: `sql/practice.sql`

## 4) IntelliJ Database connection
Create a PostgreSQL data source with:
- Host: `localhost`
- Port: `5432`
- Database: `sql_learning`
- User: `sql_user`
- Password: `sql_pass`

Then click **Test Connection** and open query console.

## 5) Recommended learning flow
1. Run basic `SELECT` on each table.
2. Practice joins on `students`, `courses`, `enrollments`.
3. Move to `GROUP BY`, `HAVING`, and subqueries.
4. Re-run `npm run db:reset` anytime to return to clean data.

