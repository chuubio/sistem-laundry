use sistem_laundry;

create index idx_pesanan_status on pesanan(status_laundry);
create index idx_pesanan_tanggal_target_selesai on pesanan(tanggal_target_selesai);
create index idx_pembayaran_tanggal_bayar on pembayaran(tanggal_bayar);