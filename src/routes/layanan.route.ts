import { Router } from "express";
import { getLayananDetail, getLayananList } from "@controllers/layanan.controller";

const router = Router();

router.route("/")
	.get(getLayananList)
	.post((req, res, next) => {
		if (req.body?.id || req.body?.id_layanan) {
			return getLayananDetail(req, res, next);
		}
		return getLayananList(req, res, next);
	});

router.route("/:id")
	.get(getLayananDetail)
	.post(getLayananDetail);

export default router;
