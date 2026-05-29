/* melakukan penggabungan tabel untuk menghasilkan tabel ekspor_jabar_final
 */
create table ekspor_jabar_final as
select
n.*,
v.volume_ekspor,
v."satuan (Kilogram)"
from data_nilai_ekspor_jabar n
LEFT JOIN data_volume_ekspor_jabar v
on n.id = v.id;


/* merubah nama pada beberapa kolom*/
alter table ekspor_jabar_final 
rename column kode_hs to kode_komoditas;

alter table ekspor_jabar_final 
rename column jenis_barang to comodity;

alter table ekspor_jabar_final  
rename column kategori to category;

alter table ekspor_jabar_final 
rename column nilai_ekspor to expor_value;

alter table ekspor_jabar_final 
rename column volume_ekspor to expor_volume;

alter table ekspor_jabar_final 
rename column nama_provinsi to province;

/* melihat kolom pada tabel ekspor_jabar_final */
SELECT column_name, data_type, is_nullable
FROM information_schema.columns
WHERE table_name = 'ekspor_jabar_final';

/* menghapus beberapa kolom yang tidak diperlukan*/
alter table ekspor_jabar_final drop column "satuan (USD Dolar)";
alter table ekspor_jabar_final drop column "satuan (Kilogram)";

/* membuat virtual tabel (view) untuk agregasi*/
create view vw_export_value_summary as
select tahun, category, comodity,
sum(expor_value) as total_export_usd
from ekspor_jabar_final group by tahun, category, comodity;

create view vw_export_volume_summary as
select tahun, category, comodity,
sum(expor_volume) as total_export_volume
from ekspor_jabar_final group by tahun, category, comodity;

create view vw_export_category as
select tahun, category,
sum(expor_value) as total_export_usd,
sum(expor_volume) as total_export_volume
from ekspor_jabar_final 
group by tahun, category;

create view vw_export_commodity as
select tahun, category, comodity,
sum(expor_value) as total_export_usd,
sum(expor_volume) as total_export_volume
from ekspor_jabar_final 
group by tahun, category, comodity;





