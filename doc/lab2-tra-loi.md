# LAB 2 - CAU TRA LOI
# Linux, vi, Git, Makefile, Tcl

## PHAN 1 - LINUX

### Q1. Commit TREO, FAIL va PASS

- a1f3c09: TREO.
- 5be2d14: FAIL.
- c7e90aa: PASS.

Phien ban TREO co the bi loi FSM hoac tin hieu
valid/ready, lam cho testbench khong nhan duoc
ket qua dung thoi gian.

### Q2. Tong so phep nhan sai

run_02.log: 103 phep nhan sai.
run_03.log: 88 phep nhan sai.

Tong: 103 + 88 = 191.

Chi co 20 dong LOI vi testbench chi in mot
so vi du loi, khong in tat ca phep nhan sai.

Lenh:
grep -h 'phep nhan sai' logs/*.log

### Q3. Quy luat phep nhan sai

Cac phep nhan sai co b voi bit 15 bang 1.

Du doan FSM xu ly thieu bit cao nhat cua b,
co the do bo dem dung som mot chu ky.

### Q4. Kiem tra phep nhan bang Python

Lenh:
python3 -c "print(hex(0x0003 * (0x8001 % 0x8000)))"

Ket qua: 0x3.

Trong log:
a=0x0003 b=0x8001 p=0x00000003.

Ket qua trung voi phep nhan khi bo bit 15.

### Q5. Khac nhau giua > va >>

> ghi de noi dung file cu.
>> ghi them vao cuoi file.

Lenh:
grep -h LOI logs/*.log > doc/loi-mau.txt
wc -l doc/loi-mau.txt

grep -h LOI logs/*.log >> doc/loi-mau.txt
wc -l doc/loi-mau.txt

Dung > lan hai khong lam tang so dong.
Dung >> lan hai lam so dong tang gap doi.


## PHAN 2 - VIM

### Q6. Cac loi da sua

1. Doi wire va reg thanh logic.
2. Doi reset thanh rst.
3. Doi prod thanh p.
4. Sua a tu [W:0] thanh [W-1:0].
5. Sua p tu [W-1:0] thanh [2*W-1:0].
6. Them dau phay sau khai bao b.

Cac thay doi tren gom nhieu vi tri khai bao.
Can doi chieu tung vi tri neu thay yeu cau
dem chinh xac 6 cho sai.

### Q7. Vi sao dung \ <prod\ >?

Trong Vim, mau \<prod\> chi khop nguyen tu prod
(khong co dau cach trong mau thuc te).

Neu chi tim prod, co the thay nham phan
prod trong ten dai hon, vi du product.

Lenh:
:%s/\<prod\>/p/g

### Q8. Do rong cua p

Voi W = 16, p can 2W = 32 bit.

0xFFFF * 0xFFFF = 0xFFFE0001.

Neu p chi co 16 bit, 16 bit cao bi cat,
ket qua chi con 0x0001.


## PHAN 3 - GIT

### Q9. Lich su Git

Lenh:
git log --oneline --graph --all

Repo ca nhan co commit merge:
97b570b - Merge nhanh readme.

Lich su chi tiet duoc ghi o cuoi file.

### Q10. Vi sao push cua An bi tu choi?

Vi Binh da push commit moi len remote truoc.

Nhanh cua An chua co thay doi cua Binh,
nen Git tu choi push de tranh mat du lieu.

An can git pull, xu ly conflict, git add,
git commit, sau do git push.

### Q11. Vi sao khong commit sim/?

sim/ chua file sinh ra khi bien dich va mo phong,
co the tao lai tu ma nguon.

Neu lo commit, dung:
git rm -r --cached sim

Lenh nay bo sim/ khoi Git nhung van giu
cac file tren o dia.

### Q12. Merge fast-forward

Fast-forward xay ra khi nhanh dich khong co
commit phan ky, Git chi can di chuyen con
tro nhanh den commit moi.

Merge --no-ff tao merge commit rieng,
giup theo doi viec gop nhanh ro rang hon.

Can thuc hanh va doi chieu git log --graph
cua lan merge fast-forward neu nghiem thu.


## PHAN 4 - MAKEFILE

### Q13. Tai sao make sim-icarus khong bien dich lai?

make so sanh thoi gian sua doi cua file
nguon va file dich.

Neu file dich moi hon file nguon thi
khong can bien dich lai.

Sau touch rtl/mul16.sv, nguon moi hon
nen make phai bien dich lai.

Target sim khai bao PHONY nen luon chay.

### Q14. Neu co file ten clean

Neu clean khong co .PHONY, make co the
xem target da ton tai va khong chay.

.PHONY: clean giup lenh clean luon chay.

Lenh thu:
touch clean
make clean
rm -f clean

### Q15. Ghi de bien Makefile

Lenh:
make trace A=200 B=7 W=8

Ghi de cac bien A, B, W.

A = 200
B = 7
W = 8

Toan tu ?= gan gia tri mac dinh
nhung cho phep ghi de tu dong lenh.


## PHAN 5 - TCL

### Q16. Khac nhau giua " " va { }

puts "W = $w" thay bien w bang gia tri.

puts {W = $w} in nguyen chu $w.

Dung { } voi if va expr de tranh thay
the bien qua som va xu ly bieu thuc an toan.

### Q17. Ti le phep nhan sai

Cong thuc:
Ti le = so phep nhan sai / 206 * 100.

run_01.log: TREO, khong co ti le.
run_02.log: 103/206 = 50.0%.
run_03.log: 88/206 = 42.7%.
run_04.log: 0.0%.
run_05.log: 0.0%.

Lenh Tcl:
format "%.1f%%" [expr {100.0 * $sai / 206}]

Da them cot Ti le vao script tong_hop_log.tcl.

### Q18. Vi sao nen dung Tcl?

Tcl duoc su dung trong Yosys, OpenSTA,
OpenROAD de tu dong hoa cac buoc thiet ke,
tong hop va phan tich timing.

Tcl phu hop vi co the dieu khien truc tiep
cac lenh cua cong cu EDA.

## PHU LUC - LICH SU GIT THUC TE

```text
* 0a79f9e Them cot ti le phan tram loi
* 8f7a58f Hoan thien cau tra loi Lab 2
* 391387b Them script Tcl tong hop log
* 1a66bfd Hoan thien Makefile: lint, sim, trace
* be445bf Bo thu muc sim khoi repo
* c90d6da Lo commit sim
* ff2205f Them dong ghi chu vao README
*   97b570b Merge nhanh readme
|\  
| * 8884008 Dien ten va MSSV vao README
|/  
* 07ccfca Khoi tao repo tu goi phat, sua khai bao cong mul16
```

## BANG CHUNG THUC HANH GIT

### Q9 - Lich su Git ca nhan
```text
* 95eabfb Thu merge fast-forward
* 938d29f Hoan thien 18 cau tra loi Lab 2
* 0a79f9e Them cot ti le phan tram loi
* 8f7a58f Hoan thien cau tra loi Lab 2
* 391387b Them script Tcl tong hop log
* 1a66bfd Hoan thien Makefile: lint, sim, trace
* be445bf Bo thu muc sim khoi repo
* c90d6da Lo commit sim
* ff2205f Them dong ghi chu vao README
*   97b570b Merge nhanh readme
|\  
| * 8884008 Dien ten va MSSV vao README
|/  
* 07ccfca Khoi tao repo tu goi phat, sua khai bao cong mul16
```

### Q9 - Lich su Git An va Binh
```text
*   d68a7dc Gop SUB va AND
|\  
| * 462c590 Binh: them SUB
* | f030e7b An: them AND
|/  
* efa723e An: khung ALU
```

### Q12 - Fast-forward
Da thuc hien git merge lab2-fast-forward.
Git thong bao Fast-forward.
Commit thu nghiem: 95eabfb.
Khac voi merge --no-ff o commit 97b570b,
fast-forward khong tao merge commit rieng.
