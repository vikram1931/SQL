import { PGlite } from "@electric-sql/pglite";
import fs from "node:fs";
try {
  const db = new PGlite();

  // Set up the DB files
  const createTables = fs.readFileSync("create-tables.sql", "utf8");
  const insertCarsData = fs.readFileSync("insert-cars-data.sql", "utf8");
  const insertDealershipsData = fs.readFileSync("populate-tables.sql", "utf8");

  try {
    await db.exec(createTables);
    await db.exec(insertCarsData);
    await db.exec(insertDealershipsData);
  } catch (error) {
    console.error("Message:", error.message);
  }

  // Run the changes made in DM section
  const crudOperations = fs.readFileSync("crud-operations.sql", "utf8");
  await db.exec(crudOperations);

  //alter the existing cars table
  const alterCarsData = fs.readFileSync("alter-table.sql", "utf-8");
  await db.exec(alterCarsData);
  // Load the SQL query file
  const query = fs.readFileSync("query.sql", "utf8");

  // Run the query from the query file
  const response = await db.query(query);

  console.clear();
  console.table(response.rows);
} catch (error) {
  console.error("Database error:", error);
}
