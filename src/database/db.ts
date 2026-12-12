import mysql from "mysql2/promise";

export const pool = mysql.createPool({
	host: process.env.DB_HOST ?? "localhost",
	port: Number(process.env.DB_PORT ?? 3306),
	user: process.env.DB_USER ?? "laundry_petugas",
	password: process.env.DB_PASSWORD ?? "Petugas123",
	database: process.env.DB_NAME ?? "sistem_laundry",
	waitForConnections: true,
	connectionLimit: 10,
	queueLimit: 0,
});

/**
 * Tagged template query helper agar query tetap aman (parameterized)
 * dan mendukung sintaks: await sql<T[]>`SELECT ... WHERE id = ${id}`
 */
export async function sql<T = any>(
	strings: TemplateStringsArray,
	...values: any[]
): Promise<T> {
	let query = strings[0] ?? "";
	for (let i = 0; i < values.length; i++) {
		query += "?" + strings[i + 1];
	}
	const [rows] = await pool.query(query, values);
	return rows as T;
}
