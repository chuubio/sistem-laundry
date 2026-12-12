import type { Admin } from "@models/admin.model";
import { findAllAdmin, findAdminById } from "@repositories/admin.repository";
import { NotFoundError } from "@app-types/app-error";

export async function getAdmin(): Promise<Admin[]> {
	return await findAllAdmin();
}

export async function getAdminById(id: string): Promise<Admin> {
	const admin = await findAdminById(id);
	if (!admin) {
		throw new NotFoundError(`Admin dengan ID '${id}' tidak ditemukan`);
	}
	return admin;
}
