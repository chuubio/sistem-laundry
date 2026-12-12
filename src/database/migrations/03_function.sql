use sistem_laundry;

delimiter //

-- 1. function hitung total harga
drop function if exists hitung_total_harga //
create function hitung_total_harga(
    p_berat decimal(10,2),
    p_harga decimal(10,2)
)
returns decimal(10,2)
deterministic
begin
    if p_berat is null or p_berat <= 0 then
        signal sqlstate '45000'
        set message_text = 'berat harus lebih besar dari 0';
    end if;

    if p_harga is null or p_harga <= 0 then
        signal sqlstate '45000'
        set message_text = 'harga harus lebih besar dari 0';
    end if;

    return round(p_berat * p_harga, 2);
end //

-- 2. function hitung tanggal target selesai
drop function if exists hitung_tanggal_target_selesai //
create function hitung_tanggal_target_selesai(
    p_durasi_hari varchar(10)
)
returns timestamp
deterministic
begin
    declare v_durasi_angka int;

    if p_durasi_hari is null or p_durasi_hari not in ('Express', '1', '2', '3', '5') then
        signal sqlstate '45000'
        set message_text = 'durasi layanan tidak valid';
    end if;

    set v_durasi_angka = case when p_durasi_hari = 'Express' then 0
        else cast(p_durasi_hari as unsigned)
    end;

    return current_timestamp + interval v_durasi_angka day;
end //

-- 3. function hitung tanggal selesai (dipanggil oleh trigger update_tanggal_selesai)
drop function if exists hitung_tanggal_selesai //
create function hitung_tanggal_selesai(
    p_status_baru varchar(30),
    p_status_lama varchar(30)
)
returns timestamp
deterministic
begin
    if p_status_baru = 'Selesai' and (p_status_lama is null or p_status_lama <> 'Selesai') then
        return current_timestamp;
    end if;
    return null;
end //

delimiter ;
