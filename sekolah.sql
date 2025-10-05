create database sekolah;
use sekolah;

create table siswa (
	id int auto_increment primary key,
	nama varchar(50) not null,
	umur int,
	jurusan varchar(30)
	);

create table nilai(
	id int auto_increment primary key,
	siswa_id int,
	mata_pelajaran varchar(50),
	nilai int, 
	foreign key (siswa_id) references siswa(id)
	);

insert into siswa (nama, umur, jurusan)
values 
('Andi', 16, 'IPA'),
('Budi', 17, 'IPS'),
('Lara', 16, 'IPA'),
('Raven', 17, 'IPS'),
('Anna', 16, 'IPA');

insert into nilai (siswa_id, mata_pelajaran, nilai)
values
(1, 'Matematika', 85),
(1, 'Fisika', 90),
(2, 'Bahasa Inggris', 88),
(3, 'Biologi', 92),
(4, 'Ekonomi', 80),
(5, 'Kimia', 87);

select * from siswa;
select nama, jurusan from siswa where jurusan = 'IPA';
select siswa.nama, AVG(nilai.nilai) as rata_nilai 
from siswa 
join nilai on siswa.id = nilai.siswa_id 
group by siswa.nama;

update siswa 
set jurusan = 'IPS'
where nama = 'Andi'

select * from siswa;

delete from nilai 
where mata_pelajaran = 'Ekonomi';

select * from nilai;

-- Commit kedua: menambahkan data siswa dan nilai

-- Commit ketiga: menambahkan query SELECT, UPDATE, DELETE



