import type { Request, Response } from "express";
import { asyncHandler } from "@lib/async-handler";
import { adminIdParamSchema } from "@models/admin.model";
import { getAdmin, getAdminById } from "@services/admin.service";
import { ValidationError } from "@app-types/app-error";

export const getAdminController = asyncHandler(async (req: Request, res: Response) => {
	const adminList = await getAdmin();

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil data admin",
		data: adminList,
	});
});

export const getAdminDetail = asyncHandler(async (req: Request, res: Response) => {
	const rawId = req.params.id || req.body?.id || req.body?.id_petugas;
	const result = adminIdParamSchema.safeParse({ id: rawId });

	if (!result.success) {
		throw new ValidationError("Parameter ID admin tidak valid");
	}

	const admin = await getAdminById(result.data.id);

	res.status(200).json({
		success: true,
		message: "Berhasil mengambil detail admin",
		data: admin,
	});
});
