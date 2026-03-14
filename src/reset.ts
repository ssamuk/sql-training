import pool from "./db";
import { readFile } from "node:fs/promises";
import { join } from "node:path";

async function runFile(fileName: string): Promise<void> {
  const filePath = join(__dirname, fileName);
  const sql = await readFile(filePath, "utf8");
  await pool.query(sql);
}

async function resetDb(): Promise<void> {
  try {
    await runFile("schema.sql");
    await runFile("seed.sql");
    console.log("Database reset complete.");
  } finally {
    await pool.end();
  }
}

resetDb().catch((error: unknown) => {
  console.error("Reset failed:", error);
  process.exit(1);
});
