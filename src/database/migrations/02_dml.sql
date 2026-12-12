use sistem_laundry;

insert into pelanggan (id_pelanggan, nama, nomor_telepon, alamat) values
('PEL001', 'Amalia R', '081234567890', 'Jl. Sangatta'),
('PEL002', 'Jasmine Ayu', '081234567891', 'Jl. Jawa');

insert into petugas (id_petugas, nama, nomor_telepon) values
('PET001', 'Rahmanda A', '081234567893'),
('PET002', 'Ayu J', '081234567894');

insert into layanan (id_layanan, nama_layanan,durasi_hari, satuan, harga) values
('LYN001', 'Cuci Kering', 'Express', 'kg', 12000),
('LYN002', 'Cuci Kering', '1', 'kg', 10000),
('LYN003', 'Cuci Kering', '2', 'kg', 8500),
('LYN004', 'Cuci Kering', '3', 'kg', 7000),
('LYN005', 'Cuci Kering', '5', 'kg', 6000),
('LYN006', 'Cuci Setrika', 'Express', 'kg', 15000),
('LYN007', 'Cuci Setrika', '1', 'kg', 10000),
('LYN008', 'Cuci Setrika', '2', 'kg', 9000),
('LYN009', 'Cuci Setrika', '3', 'kg', 8500),
('LYN010', 'Cuci Setrika', '5', 'kg', 7500);

insert into pesanan (id_pesanan, id_pelanggan, id_petugas, id_layanan, berat, total_harga, status_laundry, metode_penyerahan, tanggal_selesai, tanggal_target_selesai, catatan) values
('PSN001', 'PEL001', 'PET001', 'LYN001', 3.00, 36000, 'Selesai', 'Diambil Sendiri', current_timestamp, current_timestamp, 'Pakaian sehari-hari'),
('PSN002', 'PEL002', 'PET002', 'LYN002', 4.00, 40000, 'Diproses', 'Diambil Sendiri', null, current_timestamp + interval 1 day, 'Pisahkan pakaian putih');

insert into pembayaran (id_pembayaran, id_pesanan, jumlah_bayar, metode_pembayaran, status_pembayaran) values
('BYR001', 'PSN001', 36000, 'Tunai', 'Lunas'),
('BYR002', 'PSN002', 40000, 'QRIS', 'Lunas');

select id_layanan, nama_layanan, durasi_hari, satuan, harga from layanan;