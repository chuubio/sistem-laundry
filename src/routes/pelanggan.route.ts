import { Router } from "express";
import { getPelangganController, getPelangganDetail } from "@controllers/pelanggan.controller";

const router = Router();

router.route("/")
	.get(getPelangganController)
	.post((req, res, next) => {
		if (req.body?.id || req.body?.id_pelanggan) {
			return getPelangganDetail(req, res, next);
		}
		return getPelangganController(req, res, next);
	});

router.route("/:id")
	.get(getPelangganDetail)
	.post(getPelangganDetail);

export default router;
