.data
    nhap_so: .asciiz "Nhap mot so: "
    chu_1:   .asciiz "Tong tu 1 den "
    chu_2:   .asciiz " la: "

.text
main:
    li $v0, 4
    la $a0, nhap_so
    syscall
    li $v0, 5
    syscall
    move $s0, $v0

    li $s1, 0
    li $t0, 1
vong_lap:
    bgt $t0, $s0, xuat_kq
    add $s1, $s1, $t0
    addi $t0, $t0, 1
    j vong_lap

xuat_kq:
    li $v0, 4
    la $a0, chu_1
    syscall
    move $a0, $s0
    li $v0, 1
    syscall
    li $v0, 4
    la $a0, chu_2
    syscall
    move $a0, $s1
    li $v0, 1
    syscall

    li $v0, 10
    syscall
