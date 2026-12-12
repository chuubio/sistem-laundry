use sistem_laundry;

delimiter //

-- 1. trigger update tanggal selesai (memanggil function hitung_tanggal_selesai)
drop trigger if exists update_tanggal_selesai //
create trigger update_tanggal_selesai
before update on pesanan
for each row
begin
    if new.status_laundry = 'Selesai' and (old.status_laundry is null or old.status_laundry <> 'Selesai') then
        set new.tanggal_selesai = hitung_tanggal_selesai(new.status_laundry, old.status_laundry);
    end if;
end //

-- 2. trigger validasi pembayaran lunas
drop trigger if exists validasi_pembayaran_lunas //
create trigger validasi_pembayaran_lunas
before insert on pembayaran
for each row
begin
    declare v_total_harga decimal(10,2);

    if new.id_pesanan is null or trim(new.id_pesanan) = '' then
        signal sqlstate '45000'
        set message_text = 'id pesanan tidak boleh kosong';
    end if;

    if not exists (select 1 from pesanan where id_pesanan = new.id_pesanan) then
        signal sqlstate '45000'
        set message_text = 'id pesanan tidak ditemukan';
    end if;

    if new.metode_pembayaran is null or new.metode_pembayaran not in ('Tunai', 'QRIS', 'Transfer') then
        signal sqlstate '45000'
        set message_text = 'metode pembayaran tidak valid';
    end if;

    if new.jumlah_bayar is null or new.jumlah_bayar <= 0 then
        signal sqlstate '45000'
        set message_text = 'jumlah bayar harus lebih besar dari 0';
    end if;

    select total_harga into v_total_harga
    from pesanan where id_pesanan = new.id_pesanan;

    if new.jumlah_bayar <> v_total_harga then
        signal sqlstate '45000'
        set message_text = 'jumlah bayar tidak sesuai dengan total harga';
    end if;

    set new.status_pembayaran = 'Lunas';
end //

-- 3. trigger validasi berat pesanan
drop trigger if exists validasi_berat_pesanan //
create trigger validasi_berat_pesanan
before insert on pesanan
for each row
begin
    if new.berat is null or new.berat <= 0 then
        signal sqlstate '45000'
        set message_text = 'berat pesanan harus lebih besar dari 0';
    end if;
end //

delimiter ;
