import type { Layanan } from "@models/layanan.model";
import { sql } from "../database/db";

export async function findAllLayanan(): Promise<Layanan[]> {
	const rows = await sql<Layanan[]>`SELECT id_layanan, nama_layanan, durasi_hari, satuan, harga FROM view_daftar_layanan ORDER BY id_layanan ASC`;
	return Array.from(rows);
}

export async function findLayananById(id: string): Promise<Layanan | null> {
	const rows = await sql<Layanan[]>`SELECT id_layanan, nama_layanan, durasi_hari, satuan, harga FROM view_daftar_layanan WHERE id_layanan = ${id} LIMIT 1`;
	return rows[0] ?? null;
}
