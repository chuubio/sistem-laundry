use sistem_laundry;

drop view if exists view_daftar_pesanan;
create sql security definer view view_daftar_pesanan as
select
	p.id_pesanan,
	pl.nama as nama_pelanggan,
	pt.nama as nama_petugas,
	l.nama_layanan,
	l.durasi_hari,
	p.berat,
	p.total_harga,
	p.status_laundry,
	p.metode_penyerahan,
	p.tanggal_masuk,
	p.tanggal_target_selesai,
	p.tanggal_selesai
from pesanan p
join pelanggan pl
	on p.id_pelanggan = pl.id_pelanggan
join petugas pt
	on p.id_petugas = pt.id_petugas
join layanan l
	on p.id_layanan = l.id_layanan;

drop view if exists view_status_pesanan;
create sql security definer view view_status_pesanan as
select
    p.id_pesanan,
    pl.nama as nama_pelanggan,
    l.nama_layanan,
    l.durasi_hari,
    p.berat,
    p.status_laundry,
    p.tanggal_masuk,
    p.tanggal_target_selesai,
    p.tanggal_selesai
from pesanan p
join pelanggan pl
    on p.id_pelanggan = pl.id_pelanggan
join layanan l
    on p.id_layanan = l.id_layanan;

drop view if exists view_pembayaran;
create sql security definer view view_pembayaran as
select
    py.id_pembayaran,
	p.id_pesanan,
    pl.nama as nama_pelanggan,
    p.total_harga,
    py.jumlah_bayar,
	py.tanggal_bayar,
    py.metode_pembayaran,
    py.status_pembayaran
from pesanan p
join pelanggan pl
    on p.id_pelanggan = pl.id_pelanggan
join pembayaran py
    on p.id_pesanan = py.id_pesanan;

drop view if exists view_daftar_layanan;
create sql security definer view view_daftar_layanan as
select
    id_layanan,
    nama_layanan, 
    durasi_hari,
    satuan,
    harga
from layanan;

drop view if exists view_daftar_pelanggan;
create sql security definer view view_daftar_pelanggan as
select
    id_pelanggan,
    nama,
    nomor_telepon,
    alamat
from pelanggan;

drop view if exists view_daftar_petugas;
create sql security definer view view_daftar_petugas as
select
    id_petugas,
    nama,
    nomor_telepon
from petugas;

drop view if exists view_daftar_admin;
create sql security definer view view_daftar_admin as
select
    id_petugas as id_admin,
    nama,
    nomor_telepon
from petugas;
