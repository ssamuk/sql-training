import { readFile } from "node:fs/promises";
import { join } from "node:path";
import pool from "./db";

async function seed(): Promise<void> {
  const seedSql = await readFile(join(__dirname, "seed.sql"), "utf8");
  const client = await pool.connect();
  try {
    await client.query("BEGIN");
    await client.query(seedSql);
    await client.query("COMMIT");
    console.log("Seed data inserted.");
  } catch (error) {
    await client.query("ROLLBACK");
    throw error;
  } finally {
    client.release();
    await pool.end();
  }
}

seed().catch((error: unknown) => {
  console.error("Seed failed:", error);
  process.exit(1);
});
