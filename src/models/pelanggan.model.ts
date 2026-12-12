import { z } from "zod";

export const pelangganSchema = z.object({
	id_pelanggan: z.string(),
	nama: z.string(),
	nomor_telepon: z.string().nullable(),
	alamat: z.string().nullable(),
});

export const pelangganIdParamSchema = z.object({
	id: z.string().min(1, "ID pelanggan tidak boleh kosong"),
});

export type Pelanggan = z.infer<typeof pelangganSchema>;
export type PelangganIdParam = z.infer<typeof pelangganIdParamSchema>;
