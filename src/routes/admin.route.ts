import { Router } from "express";
import { getAdminController, getAdminDetail } from "@controllers/admin.controller";

const router = Router();

router.route("/")
	.get(getAdminController)
	.post((req, res, next) => {
		if (req.body?.id || req.body?.id_petugas) {
			return getAdminDetail(req, res, next);
		}
		return getAdminController(req, res, next);
	});

router.route("/:id")
	.get(getAdminDetail)
	.post(getAdminDetail);

export default router;
