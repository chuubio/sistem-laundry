import type { Admin } from "@models/admin.model";
import { sql } from "../database/db";

export async function findAllAdmin(): Promise<Admin[]> {
	const rows = await sql<Admin[]>`SELECT id_petugas, nama, nomor_telepon FROM view_daftar_petugas ORDER BY id_petugas ASC`;
	return Array.from(rows);
}

export async function findAdminById(id: string): Promise<Admin | null> {
	const rows = await sql<Admin[]>`SELECT id_petugas, nama, nomor_telepon FROM view_daftar_petugas WHERE id_petugas = ${id} LIMIT 1`;
	return rows[0] ?? null;
}
