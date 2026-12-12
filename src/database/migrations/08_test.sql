use sistem_laundry;

-- 1. Pengujian registrasi pelanggan & lihat daftar pelanggan (hanya id_pelanggan dan nama)
call insert_pelanggan('PEL003', 'Pak Bowo', '081234567842', 'Jl. Indonesia');
call lihat_daftar_pelanggan();

-- 2. Pengujian insert_pesanan dengan input valid (durasi reguler & durasi Express)
call insert_pesanan('PSN004', 'PEL002', 'PET001', 'LYN003', 12.00, 'Diambil Sendiri', null);
call insert_pesanan('PSN005', 'PEL001', 'PET001', 'LYN001', 2.50, 'Diantar', 'Layanan Express');
select * from pesanan;

-- 3. Pengujian lihat_status_pesanan (ID pesanan & pelanggan cocok vs salah)
call lihat_status_pesanan('PSN004', 'PEL002');
-- Skenario negatif (harus ditolak):
-- call lihat_status_pesanan('PSN004', 'PEL001');

-- 4. Pengujian insert_pembayaran (valid, salah pemilik, salah nominal, & sudah dibayar)
-- Skenario negatif salah pemilik (harus ditolak):
-- call insert_pembayaran('BYR004', 'PSN004', 'PEL001', 102000.00, 'Tunai');
-- Skenario negatif jumlah bayar tidak sesuai (harus ditolak):
-- call insert_pembayaran('BYR004', 'PSN004', 'PEL002', 50000.00, 'Tunai');
-- Skenario positif membayar pesanan milik sendiri:
call insert_pembayaran('BYR004', 'PSN004', 'PEL002', 102000.00, 'Tunai');
-- Skenario negatif membayar pesanan yang sudah dibayar (harus ditolak):
-- call insert_pembayaran('BYR005', 'PSN004', 'PEL002', 102000.00, 'QRIS');
select * from pembayaran;

-- 5. Pengujian update_status_laundry
call update_status_laundry('PSN004', 'Diproses');
select id_pesanan, status_laundry, tanggal_selesai from pesanan;

-- 6. Pengujian prosedur daftar & view
call lihat_daftar_layanan();
call lihat_daftar_pesanan();
select * from view_daftar_pesanan where status_laundry <> 'Selesai';
select * from view_pembayaran;
show procedure status where db = 'sistem_laundry';