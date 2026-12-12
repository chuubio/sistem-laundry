import type { Request, Response } from "express";
import { asyncHandler } from "@lib/async-handler";
import { pelangganIdParamSchema } from "@models/pelanggan.model";
import { getPelanggan, getPelangganById } from "@services/pelanggan.service";
import { ValidationError } from "@app-types/app-error";

export const getPelangganController = asyncHandler(async (req: Request, res: Response) => {
	const pelanggan = await getPelanggan();

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil data pelanggan",
		data: pelanggan,
	});
});

export const getPelangganDetail = asyncHandler(async (req: Request, res: Response) => {
	const rawId = req.params.id || req.body?.id || req.body?.id_pelanggan;
	const result = pelangganIdParamSchema.safeParse({ id: rawId });

	if (!result.success) {
		throw new ValidationError("Parameter ID pelanggan tidak valid");
	}

	const pelanggan = await getPelangganById(result.data.id);

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil detail pelanggan",
		data: pelanggan,
	});
});
