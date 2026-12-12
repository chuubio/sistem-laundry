import type { Pelanggan } from "@models/pelanggan.model";
import { sql } from "../database/db";

export async function findAllPelanggan(): Promise<Pelanggan[]> {
	const rows = await sql<Pelanggan[]>`SELECT id_pelanggan, nama, nomor_telepon, alamat FROM view_daftar_pelanggan ORDER BY id_pelanggan ASC`;
	return Array.from(rows);
}

export async function findPelangganById(id: string): Promise<Pelanggan | null> {
	const rows = await sql<Pelanggan[]>`SELECT id_pelanggan, nama, nomor_telepon, alamat FROM view_daftar_pelanggan WHERE id_pelanggan = ${id} LIMIT 1`;
	return rows[0] ?? null;
}
