use sistem_laundry;

create role if not exists 'pelanggan', 'petugas', 'admin';

create user if not exists 'laundry_pelanggan'@'localhost' identified by 'Pelanggan123';
create user if not exists 'laundry_petugas'@'localhost' identified by 'Petugas123';
create user if not exists 'laundry_admin'@'localhost' identified by 'Admin123';

grant 'pelanggan' to 'laundry_pelanggan'@'localhost';
grant 'petugas' to 'laundry_petugas'@'localhost';
grant 'admin' to 'laundry_admin'@'localhost';

set default role all to 'laundry_pelanggan'@'localhost';
set default role all to 'laundry_petugas'@'localhost';
set default role all to 'laundry_admin'@'localhost';

grant select on sistem_laundry.view_daftar_layanan to 'pelanggan';
grant select on sistem_laundry.view_status_pesanan to 'pelanggan';
grant execute on procedure sistem_laundry.lihat_daftar_layanan to 'pelanggan';
grant execute on procedure sistem_laundry.lihat_status_pesanan to 'pelanggan';
grant execute on procedure sistem_laundry.insert_pembayaran to 'pelanggan';

grant select on sistem_laundry.view_daftar_layanan to 'petugas';
grant select on sistem_laundry.view_status_pesanan to 'petugas';
grant select on sistem_laundry.view_daftar_pesanan to 'petugas';
grant select on sistem_laundry.view_pembayaran to 'petugas';
grant select on sistem_laundry.view_daftar_pelanggan to 'petugas';
grant select on sistem_laundry.view_daftar_petugas to 'petugas';
grant select on sistem_laundry.view_daftar_admin to 'petugas';
grant select on sistem_laundry.pelanggan to 'petugas';
grant select on sistem_laundry.petugas to 'petugas';

grant execute on procedure sistem_laundry.lihat_daftar_layanan to 'petugas';
grant execute on procedure sistem_laundry.lihat_status_pesanan to 'petugas';
grant execute on procedure sistem_laundry.insert_pelanggan to 'petugas';
grant execute on procedure sistem_laundry.insert_pesanan to 'petugas';
grant execute on procedure sistem_laundry.update_status_laundry to 'petugas';
grant execute on procedure sistem_laundry.insert_pembayaran to 'petugas';
grant execute on procedure sistem_laundry.lihat_daftar_pesanan to 'petugas';
grant execute on procedure sistem_laundry.lihat_daftar_pelanggan to 'petugas';
grant execute on procedure sistem_laundry.lihat_detail_pelanggan to 'petugas';
grant execute on procedure sistem_laundry.lihat_daftar_petugas to 'petugas';
grant execute on procedure sistem_laundry.lihat_detail_petugas to 'petugas';

grant select, insert, update, delete on sistem_laundry.pelanggan to 'admin';
grant select, insert, update, delete on sistem_laundry.petugas to 'admin';
grant select, insert, update, delete on sistem_laundry.layanan to 'admin';
grant select, insert, update, delete on sistem_laundry.pesanan to 'admin';
grant select, insert, update, delete on sistem_laundry.pembayaran to 'admin';

grant select on sistem_laundry.view_daftar_layanan to 'admin';
grant select on sistem_laundry.view_status_pesanan to 'admin';
grant select on sistem_laundry.view_daftar_pesanan to 'admin';
grant select on sistem_laundry.view_pembayaran to 'admin';
grant select on sistem_laundry.view_daftar_pelanggan to 'admin';
grant select on sistem_laundry.view_daftar_petugas to 'admin';
grant select on sistem_laundry.view_daftar_admin to 'admin';

grant execute on procedure sistem_laundry.lihat_daftar_layanan to 'admin';
grant execute on procedure sistem_laundry.lihat_status_pesanan to 'admin';
grant execute on procedure sistem_laundry.lihat_daftar_pesanan to 'admin';
grant execute on procedure sistem_laundry.lihat_daftar_pelanggan to 'admin';
grant execute on procedure sistem_laundry.lihat_detail_pelanggan to 'admin';
grant execute on procedure sistem_laundry.lihat_daftar_petugas to 'admin';
grant execute on procedure sistem_laundry.lihat_detail_petugas to 'admin';
grant execute on procedure sistem_laundry.insert_pelanggan to 'admin';
grant execute on procedure sistem_laundry.hapus_pelanggan to 'admin';
grant execute on procedure sistem_laundry.hapus_layanan to 'admin';
grant execute on procedure sistem_laundry.insert_pesanan to 'admin';
grant execute on procedure sistem_laundry.update_status_laundry to 'admin';
grant execute on procedure sistem_laundry.insert_pembayaran to 'admin';

grant select, insert, update, delete on sistem_laundry.* to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_daftar_layanan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_status_pesanan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_daftar_pesanan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_daftar_pelanggan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_detail_pelanggan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_daftar_petugas to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.lihat_detail_petugas to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.insert_pelanggan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.hapus_pelanggan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.hapus_layanan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.insert_pesanan to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.update_status_laundry to 'laundry_admin'@'localhost';
grant execute on procedure sistem_laundry.insert_pembayaran to 'laundry_admin'@'localhost';

flush privileges;
