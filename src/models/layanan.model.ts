import { z } from "zod";

export const layananSchema = z.object({
	id_layanan: z.string(),
	nama_layanan: z.string(),
	durasi_hari: z.string().nullable(),
	satuan: z.string().nullable(),
	harga: z.string().or(z.number()),
});

export const layananIdParamSchema = z.object({
	id: z.string().min(1, "ID layanan tidak boleh kosong"),
});

export type Layanan = z.infer<typeof layananSchema>;
export type LayananIdParam = z.infer<typeof layananIdParamSchema>;
