import { readFile } from "node:fs/promises";
import { join } from "node:path";
import pool from "./db";

async function migrate(): Promise<void> {
  const ddl = await readFile(join(__dirname, "schema.sql"), "utf8");
  const client = await pool.connect();
  try {
    await client.query("BEGIN");
    await client.query(ddl);
    await client.query("COMMIT");
    console.log("Schema migration complete.");
  } catch (error) {
    await client.query("ROLLBACK");
    throw error;
  } finally {
    client.release();
    await pool.end();
  }
}

migrate().catch((error: unknown) => {
  console.error("Migration failed:", error);
  process.exit(1);
});
