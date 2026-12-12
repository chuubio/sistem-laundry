use sistem_laundry;

create role if not exists 'pelanggan', 'petugas', 'admin';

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

flush privileges;
