import type { Request, Response } from "express";
import { asyncHandler } from "@lib/async-handler";
import { layananIdParamSchema } from "@models/layanan.model";
import { getAllLayanan, getLayananById } from "@services/layanan.service";
import { ValidationError } from "@app-types/app-error";

export const getLayananList = asyncHandler(async (req: Request, res: Response) => {
	const layanan = await getAllLayanan();

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil daftar layanan",
		data: layanan,
	});
});

export const getLayananDetail = asyncHandler(async (req: Request, res: Response) => {
	const rawId = req.params.id || req.body?.id || req.body?.id_layanan;
	const result = layananIdParamSchema.safeParse({ id: rawId });

	if (!result.success) {
		throw new ValidationError("Parameter ID layanan tidak valid");
	}

	const layanan = await getLayananById(result.data.id);

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil detail layanan",
		data: layanan,
	});
});
