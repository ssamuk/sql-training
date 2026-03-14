import dotenv from "dotenv";
import { Pool } from "pg";

dotenv.config();

const pool = new Pool({
  host: process.env.DB_HOST ?? "localhost",
  port: Number(process.env.POSTGRES_PORT ?? "5432"),
  database: process.env.POSTGRES_DB ?? "sql_learning",
  user: process.env.POSTGRES_USER ?? "sql_user",
  password: process.env.POSTGRES_PASSWORD ?? "sql_pass"
});

export default pool;

