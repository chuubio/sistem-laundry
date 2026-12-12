use sistem_laundry;

delimiter //

-- 1. INSERT PELANGGAN
drop procedure if exists insert_pelanggan //
create procedure insert_pelanggan(
	in p_id_pelanggan varchar(20),
	in p_nama varchar(100),
	in p_nomor_telepon varchar(20),
	in p_alamat varchar(255)
)
sql security definer
begin
	declare exit handler for SQLEXCEPTION
	begin
		rollback;
		resignal;
	end;
	
	start transaction;

	if p_id_pelanggan is null or trim(p_id_pelanggan) = '' then
		signal sqlstate '45000'
		set message_text = 'ID pelanggan tidak boleh kosong';
	end if;

	if p_nama is null or trim(p_nama) = '' then
		signal sqlstate '45000'
		set message_text = 'Nama pelanggan tidak boleh kosong';
	end if;
	
	insert into pelanggan(id_pelanggan, nama, nomor_telepon, alamat)
	values(p_id_pelanggan, p_nama, p_nomor_telepon, p_alamat);
	
	commit;
end //

-- 2. INSERT PESANAN
drop procedure if exists insert_pesanan //
create procedure insert_pesanan(
	in p_id_pesanan varchar(20),
	in p_id_pelanggan varchar(20),
	in p_id_petugas varchar(20),
	in p_id_layanan varchar(20),
	in p_berat decimal(10,2),
	in p_metode_penyerahan varchar(30),
	in p_catatan text
)
sql security definer
begin
	declare v_harga decimal(10,2) default null;
	declare v_total_harga decimal(10,2);
	declare v_durasi_hari varchar(10) default null;
	declare v_tanggal_target_selesai timestamp;
	
	declare exit handler for SQLEXCEPTION
	begin
		rollback;
		resignal;
	end;

	start transaction;

    if p_id_pesanan is null or trim(p_id_pesanan) = '' then
        signal sqlstate '45000'
        set message_text = 'ID pesanan tidak boleh kosong';
    end if;

    if exists (select 1 from pesanan where id_pesanan = p_id_pesanan) then
        signal sqlstate '45000'
        set message_text = 'ID pesanan sudah digunakan';
    end if;

	if p_berat is null or p_berat <= 0 then
		signal sqlstate '45000'
		set message_text = 'Berat harus lebih besar dari 0';
	end if;

	if p_id_layanan is null 
	or not exists (select 1 from layanan where id_layanan = p_id_layanan)
	then
		signal sqlstate '45000' 
		set message_text = 'Layanan tidak ditemukan';
	end if;

	if p_id_pelanggan is null 
	or not exists (select 1 from pelanggan where id_pelanggan = p_id_pelanggan)
	then
		signal sqlstate '45000'
		set message_text = 'ID pelanggan tidak ditemukan';
	end if;

	if p_id_petugas is null 
	or not exists (select 1 from petugas where id_petugas = p_id_petugas)
	then
		signal sqlstate '45000'
		set message_text = 'ID petugas tidak ditemukan';
	end if;

	if p_metode_penyerahan is null 
	or p_metode_penyerahan not in ('Diambil Sendiri', 'Diantar')
	then
		signal sqlstate '45000'
		set message_text = 'Metode penyerahan tidak valid';
	end if;

	select harga, durasi_hari
	into v_harga, v_durasi_hari
	from layanan
	where id_layanan = p_id_layanan;

	if v_durasi_hari is null
	or v_durasi_hari not in ('Express', '1', '2', '3', '5')
	then
		signal sqlstate '45000'
		set message_text = 'Durasi layanan tidak valid';
	end if;

    set v_total_harga = hitung_total_harga(p_berat, v_harga);
    set v_tanggal_target_selesai = hitung_tanggal_target_selesai(v_durasi_hari);
	
	insert into pesanan(id_pesanan, id_pelanggan, id_petugas, id_layanan, berat, total_harga, status_laundry, metode_penyerahan, tanggal_selesai, tanggal_target_selesai,catatan)
	values(p_id_pesanan, p_id_pelanggan, p_id_petugas, p_id_layanan, p_berat, v_total_harga, 'Menunggu', p_metode_penyerahan,null, v_tanggal_target_selesai, p_catatan);

	commit;
end //

-- 3. INSERT PEMBAYARAN
drop procedure if exists insert_pembayaran //
create procedure insert_pembayaran(
	in p_id_pembayaran varchar(20),
	in p_id_pesanan varchar(20),
	in p_id_pelanggan varchar(20),
	in p_jumlah_bayar decimal(10,2),
	in p_metode_pembayaran varchar(30)
)
sql security definer
begin
	declare v_total_harga decimal(10,2);
	
	declare exit handler for SQLEXCEPTION
	begin
		rollback;
		resignal;
	end;

	start transaction;

	if p_id_pembayaran is null or trim(p_id_pembayaran) = ''
	then
		signal sqlstate '45000'
		set message_text = 'ID pembayaran tidak boleh kosong';
	end if;

	if exists (select 1 from pembayaran where id_pembayaran = p_id_pembayaran)
	then
		signal sqlstate '45000'
		set message_text = 'ID pembayaran sudah digunakan';
	end if;

	if p_id_pesanan is null or trim(p_id_pesanan) = ''
	or not exists (select 1 from pesanan where id_pesanan = p_id_pesanan)
	then
		signal sqlstate '45000'
		set message_text = 'ID pesanan tidak ditemukan atau kosong';
	end if;

	if p_id_pelanggan is null or trim(p_id_pelanggan) = ''
	then
		signal sqlstate '45000'
		set message_text = 'ID pelanggan tidak boleh kosong';
	end if;

	if not exists (
		select 1
		from pesanan
		where id_pesanan = p_id_pesanan
		  and id_pelanggan = p_id_pelanggan
	)
	then
		signal sqlstate '45000'
		set message_text = 'Pesanan bukan milik pelanggan yang bersangkutan';
	end if;

	if exists (select 1 from pembayaran where id_pesanan = p_id_pesanan)
	then
		signal sqlstate '45000'
		set message_text = 'Pesanan sudah dibayar';
	end if;

	if p_jumlah_bayar is null or p_jumlah_bayar <= 0
	then
		signal sqlstate '45000'
		set message_text = 'Jumlah bayar harus lebih besar dari 0';
	end if;

	if p_metode_pembayaran is null
	or p_metode_pembayaran not in ('Tunai', 'QRIS', 'Transfer')
	then
		signal sqlstate '45000'
		set message_text = 'Metode pembayaran tidak valid';
	end if;

	select total_harga into v_total_harga
	from pesanan
	where id_pesanan = p_id_pesanan
	  and id_pelanggan = p_id_pelanggan;

	if p_jumlah_bayar <> v_total_harga
	then
		signal sqlstate '45000'
		set message_text = 'Jumlah bayar tidak sesuai dengan total harga';
	end if;

	insert into pembayaran(id_pembayaran, id_pesanan, jumlah_bayar, metode_pembayaran)
	values(p_id_pembayaran, p_id_pesanan, p_jumlah_bayar, p_metode_pembayaran);
	commit;
end //

-- 4. UPDATE STATUS LAUNDRY
drop procedure if exists update_status_laundry //
create procedure update_status_laundry(
	in p_id_pesanan varchar(20),
	in p_status_laundry varchar(30)
)
sql security definer
begin
	declare exit handler for SQLEXCEPTION
	begin
		rollback;
		resignal;
	end;

	start transaction;

	if p_id_pesanan is null
	or not exists (select 1 from pesanan where id_pesanan = p_id_pesanan)
	then
		signal sqlstate '45000'
		set message_text = 'ID pesanan tidak ditemukan atau kosong';
	end if;

	if p_status_laundry is null
	or p_status_laundry not in ('Menunggu', 'Diproses', 'Selesai')
	then
		signal sqlstate '45000'
		set message_text = 'Status laundry tidak valid';
	end if;

	update pesanan set status_laundry = p_status_laundry
	where id_pesanan = p_id_pesanan;

	commit;
end //

-- 5. LIHAT STATUS PESANAN
drop procedure if exists lihat_status_pesanan //
create procedure lihat_status_pesanan(
    in p_id_pesanan varchar(20),
    in p_id_pelanggan varchar(20)
)
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    if p_id_pesanan is null or trim(p_id_pesanan) = '' then
        signal sqlstate '45000'
        set message_text = 'ID pesanan tidak boleh kosong';
    end if;

    if p_id_pelanggan is null or trim(p_id_pelanggan) = '' then
        signal sqlstate '45000'
        set message_text = 'ID pelanggan tidak boleh kosong';
    end if;

    if not exists (
        select 1
        from pesanan
        where id_pesanan = p_id_pesanan
          and id_pelanggan = p_id_pelanggan
    ) then
        signal sqlstate '45000'
        set message_text = 'Pesanan tidak ditemukan atau bukan milik pelanggan ini';
    end if;

    select * from view_status_pesanan
    where id_pesanan = p_id_pesanan;

    commit;
end //

-- 6. LIHAT DAFTAR PESANAN
drop procedure if exists lihat_daftar_pesanan //
create procedure lihat_daftar_pesanan()
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    select * from view_daftar_pesanan
    order by tanggal_masuk desc;

    commit;
end //

-- 7. LIHAT DAFTAR PELANGGAN
drop procedure if exists lihat_daftar_pelanggan //
create procedure lihat_daftar_pelanggan()
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    select
        id_pelanggan,
        nama,
        nomor_telepon,
        alamat
    from pelanggan
    order by id_pelanggan;

    commit;
end //

-- 8. LIHAT DETAIL PELANGGAN
drop procedure if exists lihat_detail_pelanggan //
create procedure lihat_detail_pelanggan(
    in p_id_pelanggan varchar(20)
)
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    select
        id_pelanggan,
        nama,
        nomor_telepon,
        alamat
    from pelanggan
    where id_pelanggan = p_id_pelanggan
    limit 1;

    commit;
end //

-- 9. LIHAT DAFTAR PETUGAS (ADMIN)
drop procedure if exists lihat_daftar_petugas //
create procedure lihat_daftar_petugas()
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    select
        id_petugas,
        nama,
        nomor_telepon
    from petugas
    order by id_petugas;

    commit;
end //

-- 10. LIHAT DETAIL PETUGAS (ADMIN)
drop procedure if exists lihat_detail_petugas //
create procedure lihat_detail_petugas(
    in p_id_petugas varchar(20)
)
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction read only;

    select
        id_petugas,
        nama,
        nomor_telepon
    from petugas
    where id_petugas = p_id_petugas
    limit 1;

    commit;
end //

-- 11. HAPUS PELANGGAN
drop procedure if exists hapus_pelanggan //
create procedure hapus_pelanggan(
    in p_id_pelanggan varchar(20)
)
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    if p_id_pelanggan is null
       or trim(p_id_pelanggan) = '' then
        signal sqlstate '45000'
        set message_text = 'ID pelanggan wajib diisi';
    end if;

    if not exists (
        select 1
        from pelanggan
        where id_pelanggan = p_id_pelanggan
    ) then
        signal sqlstate '45000'
        set message_text = 'Pelanggan tidak ditemukan';
    end if;

    if exists (
        select 1
        from pesanan
        where id_pelanggan = p_id_pelanggan
    ) then
        signal sqlstate '45000'
        set message_text = 'Pelanggan masih memiliki pesanan';
    end if;

    delete from pelanggan
    where id_pelanggan = p_id_pelanggan;

    commit;
end //

-- 12. HAPUS LAYANAN
drop procedure if exists hapus_layanan //
create procedure hapus_layanan(
    in p_id_layanan varchar(20)
)
sql security definer
begin
    declare exit handler for sqlexception
    begin
        rollback;
        resignal;
    end;

    start transaction;

    if p_id_layanan is null
       or trim(p_id_layanan) = '' then
        signal sqlstate '45000'
        set message_text = 'ID layanan wajib diisi';
    end if;

    if not exists (
        select 1
        from layanan
        where id_layanan = p_id_layanan
    ) then
        signal sqlstate '45000'
        set message_text = 'Layanan tidak ditemukan';
    end if;

    if exists (
        select 1
        from pesanan
        where id_layanan = p_id_layanan
    ) then
        signal sqlstate '45000'
        set message_text = 'Layanan sudah digunakan dalam pesanan dan tidak dapat dihapus';
    end if;

    delete from layanan
    where id_layanan = p_id_layanan;

    commit;
end //

-- 13. LIHAT DAFTAR LAYANAN
drop procedure if exists lihat_daftar_layanan //
create procedure lihat_daftar_layanan()
sql security definer
begin
    select * from view_daftar_layanan
    order by id_layanan;
end //

delimiter ;
