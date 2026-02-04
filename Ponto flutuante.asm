
# Lab6.asm
# Laboratório de Organização de Computadores
# Operações de Ponto Flutuante na FPU
# Motor Vetorial 3D
#
# Integrantes:
# (coloque os nomes aqui)
#
# Ambiente: MARS

.data
promptAx: .asciiz "Digite Ax: "
promptAy: .asciiz "Digite Ay: "
promptAz: .asciiz "Digite Az: "
promptBx: .asciiz "Digite Bx: "
promptBy: .asciiz "Digite By: "
promptBz: .asciiz "Digite Bz: "

msgSoma: .asciiz "\nSoma (A + B): "
msgProd: .asciiz "\nProduto Escalar (A . B): "
msgMag:  .asciiz "\nMagnitude de A: "
msgNorm: .asciiz "\nVetor Normalizado de A: "
msgPar:  .asciiz " ("
msgVir:  .asciiz ", "
msgFecha:.asciiz ")"

# buffer: Ax Ay Az Bx By Bz
buffer: .space 24

.text
.globl main

main:
    # Leitura Ax
    li $v0, 4
    la $a0, promptAx
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer

    # Leitura Ay
    li $v0, 4
    la $a0, promptAy
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer+4

    # Leitura Az
    li $v0, 4
    la $a0, promptAz
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer+8

    # Leitura Bx
    li $v0, 4
    la $a0, promptBx
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer+12

    # Leitura By
    li $v0, 4
    la $a0, promptBy
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer+16

    # Leitura Bz
    li $v0, 4
    la $a0, promptBz
    syscall
    li $v0, 6
    syscall
    s.s $f0, buffer+20

    # Carregar A e B
    l.s $f2, buffer       # Ax
    l.s $f4, buffer+4     # Ay
    l.s $f6, buffer+8     # Az
    l.s $f8, buffer+12    # Bx
    l.s $f10, buffer+16   # By
    l.s $f12, buffer+20   # Bz

    # Soma Vetorial R = A + B
    add.s $f14, $f2, $f8   # Rx
    add.s $f16, $f4, $f10  # Ry
    add.s $f18, $f6, $f12  # Rz

    # Imprimir Soma
    li $v0, 4
    la $a0, msgSoma
    syscall

    li $v0, 4
    la $a0, msgPar
    syscall

    mov.s $f12, $f14
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgVir
    syscall

    mov.s $f12, $f16
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgVir
    syscall

    mov.s $f12, $f18
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgFecha
    syscall

    # Produto Escalar p = A . B
    mul.s $f20, $f2, $f8
    mul.s $f22, $f4, $f10
    add.s $f20, $f20, $f22
    mul.s $f22, $f6, $f12
    add.s $f20, $f20, $f22

    li $v0, 4
    la $a0, msgProd
    syscall
    mov.s $f12, $f20
    li $v0, 2
    syscall

    # Magnitude |A|
    mul.s $f24, $f2, $f2
    mul.s $f26, $f4, $f4
    add.s $f24, $f24, $f26
    mul.s $f26, $f6, $f6
    add.s $f24, $f24, $f26
    sqrt.s $f28, $f24

    li $v0, 4
    la $a0, msgMag
    syscall
    mov.s $f12, $f28
    li $v0, 2
    syscall

    # Normalização A^ = A / |A|
    div.s $f30, $f2, $f28
    div.s $f2,  $f4, $f28
    div.s $f4,  $f6, $f28

    li $v0, 4
    la $a0, msgNorm
    syscall

    li $v0, 4
    la $a0, msgPar
    syscall

    mov.s $f12, $f30
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgVir
    syscall

    mov.s $f12, $f2
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgVir
    syscall

    mov.s $f12, $f4
    li $v0, 2
    syscall

    li $v0, 4
    la $a0, msgFecha
    syscall

    # Encerrar
    li $v0, 10
    syscall
