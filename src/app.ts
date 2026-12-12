import "dotenv/config";
import type { Request, Response } from "express";
import express from "express";
import cors from "cors";
import { errorHandler, notFoundHandler } from "@middlewares/error.middleware";
import routes from "./routes";

const app = express();
const PORT = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use((req: Request, _res: Response, next) => {
	console.log(`[REQUEST] ${req.method} ${req.originalUrl}`);
	next();
});

app.get("/", (req: Request, res: Response) => {
	try {
		res.status(200).json({
			success: true,
			message: "REST API Sistem Manajemen & Transaksi Laundry Express is running",
			endpoints: "/api/v1",
		});
	} catch (error) {
		res.status(500).json({ message: "Internal Server Error" });
	}
});

app.use("/api/v1", routes);
app.use("/api", routes);
app.use("/", routes);

app.use(notFoundHandler);
app.use(errorHandler);

app.listen(PORT, () => {
	console.log(`Server is running on http://localhost:${PORT}`);
});

export default app;
