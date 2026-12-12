import type { Layanan } from "@models/layanan.model";
import { findAllLayanan, findLayananById } from "@repositories/layanan.repository";
import { NotFoundError } from "@app-types/app-error";

export async function getAllLayanan(): Promise<Layanan[]> {
	return await findAllLayanan();
}

export async function getLayananById(id: string): Promise<Layanan> {
	const layanan = await findLayananById(id);
	if (!layanan) {
		throw new NotFoundError(`Layanan dengan ID '${id}' tidak ditemukan`);
	}
	return layanan;
}
