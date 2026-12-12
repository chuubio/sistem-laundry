import type { Pelanggan } from "@models/pelanggan.model";
import { findAllPelanggan, findPelangganById } from "@repositories/pelanggan.repository";
import { NotFoundError } from "@app-types/app-error";

export async function getPelanggan(): Promise<Pelanggan[]> {
	return await findAllPelanggan();
}

export async function getPelangganById(id: string): Promise<Pelanggan> {
	const pelanggan = await findPelangganById(id);
	if (!pelanggan) {
		throw new NotFoundError(`Pelanggan dengan ID '${id}' tidak ditemukan`);
	}
	return pelanggan;
}
