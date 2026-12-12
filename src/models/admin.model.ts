import { z } from "zod";

export const adminSchema = z.object({
	id_petugas: z.string(),
	nama: z.string(),
	nomor_telepon: z.string().nullable(),
});

export const adminIdParamSchema = z.object({
	id: z.string().min(1, "ID admin/petugas tidak boleh kosong"),
});

export type Admin = z.infer<typeof adminSchema>;
export type AdminIdParam = z.infer<typeof adminIdParamSchema>;
