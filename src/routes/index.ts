import { Router } from "express";
import layananRoute from "./layanan.route";
import pelangganRoute from "./pelanggan.route";
import adminRoute from "./admin.route";

const router = Router();

router.use("/layanan", layananRoute);
router.use("/pelanggan", pelangganRoute);
router.use("/admin", adminRoute);
router.use("/petugas", adminRoute);

export default router;
