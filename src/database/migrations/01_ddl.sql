create database sistem_laundry;
use sistem_laundry;
show databases;

create table pelanggan (
    id_pelanggan varchar(20) primary key,
    nama varchar(100) not null,
    nomor_telepon varchar(20),
    alamat varchar(255)
);

create table petugas (
    id_petugas varchar(20) primary key,
    nama varchar(100) not null,
    nomor_telepon varchar(20)
);

create table layanan (
    id_layanan varchar(20) primary key,
    nama_layanan varchar(100) not null,
    durasi_hari varchar(10) null,
    satuan varchar(20),
    harga decimal(10,2) not null
);

create table pesanan (
    id_pesanan varchar(20) primary key,
    id_pelanggan varchar(20) not null,
    id_petugas varchar(20) not null,
    id_layanan varchar(20) not null,
    tanggal_masuk timestamp default current_timestamp,
    berat decimal(10,2) not null,
    total_harga decimal(10,2) not null,
    status_laundry varchar(30) not null,
    metode_penyerahan varchar(30),
    tanggal_selesai timestamp null,
    tanggal_target_selesai timestamp null,
    catatan text,

    foreign key (id_pelanggan)
        references pelanggan(id_pelanggan),

    foreign key (id_petugas)
        references petugas(id_petugas),

    foreign key (id_layanan)
        references layanan(id_layanan)
);

create table pembayaran (
    id_pembayaran varchar(20) primary key,
    id_pesanan varchar(20) not null,
    tanggal_bayar timestamp default current_timestamp,
    jumlah_bayar decimal(10,2) not null,
    metode_pembayaran varchar(30),
    status_pembayaran varchar(30),

    foreign key (id_pesanan)
        references pesanan(id_pesanan),

    unique (id_pesanan)
);