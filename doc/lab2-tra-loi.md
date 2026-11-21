# LAB 2 - CAU TRA LOI

## PHAN 2 - VIM

### Q6. Cac loi da sua

1. Doi kieu wire thanh logic.
2. Doi kieu reg thanh logic.
3. Doi ten reset thanh rst.
4. Doi ten prod thanh p.
5. Sua do rong a tu [W:0] thanh [W-1:0].
6. Sua do rong p tu [W-1:0] thanh [2*W-1:0].
7. Them dau phay sau khai bao b.

### Q7. Vi sao dung \<prod\>?

Vi \<prod\> chi tim dung tu prod.
Neu dung prod, Vim co the thay nham
ca nhung ten dai hon chua chuoi prod,
vi du product.

### Q8. Do rong cua p

Voi W = 16, p can 2W = 32 bit.

0xFFFF * 0xFFFF = 0xFFFE0001.

Neu p chi co 16 bit, ket qua bi cat
mat 16 bit cao, chi con 0x0001.

## PHAN 5 - TCL

### Q16. Khac nhau giua " " va { }?

puts "W = $w" thay $w bang gia tri cua bien w.

puts {W = $w} in nguyen chu $w.

Dung { } trong if va expr de giu nguyen bieu
thuc cho den khi lenh xu ly no.

### Q17. Ti le phep nhan sai

Cong thuc:
Ti le = so phep nhan sai / 206 * 100

run_01.log: TREO, khong co ti le.
run_02.log: 103/206 = 50.0%
run_03.log: 88/206 = 42.7%
run_04.log: 0.0%
run_05.log: 0.0%

### Q18. Vi sao nen dung Tcl?

Vi Yosys, OpenSTA va OpenROAD su dung Tcl
de dieu khien cac buoc thiet ke, tong hop
va phan tich timing.

