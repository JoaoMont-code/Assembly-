.data
menu:        .asciiz "\n===== CALCULADORA =====\n1 - Soma\n2 - Subtracao\n3 - Multiplicacao\n4 - Divisao\n0 - Sair\nEscolha uma opcao: "
msg_n1:      .asciiz "Digite o primeiro numero: "
msg_n2:      .asciiz "Digite o segundo numero: "
msg_result:  .asciiz "Resultado: "
msg_inv:     .asciiz "Opcao invalida!\n"
msg_zero:    .asciiz "Erro: divisao por zero!\n"
msg_fim:     .asciiz "\nPrograma encerrado.\n"

.text
.globl main

main:
menu_loop:
    li $v0, 4
    la $a0, menu
    syscall

    li $v0, 5
    syscall
    move $t0, $v0

    beq $t0, 0, sair
    beq $t0, 1, soma
    beq $t0, 2, subtracao
    beq $t0, 3, multiplicacao
    beq $t0, 4, divisao

    li $v0, 4
    la $a0, msg_inv
    syscall
    j menu_loop

soma:
    jal ler_numeros
    add $t3, $t1, $t2
    jal mostrar_resultado
    j menu_loop

subtracao:
    jal ler_numeros
    sub $t3, $t1, $t2
    jal mostrar_resultado
    j menu_loop

multiplicacao:
    jal ler_numeros
    mul $t3, $t1, $t2
    jal mostrar_resultado
    j menu_loop

divisao:
    jal ler_numeros
    beq $t2, $zero, erro_div_zero
    div $t1, $t2
    mflo $t3
    jal mostrar_resultado
    j menu_loop

erro_div_zero:
    li $v0, 4
    la $a0, msg_zero
    syscall
    j menu_loop

ler_numeros:
    li $v0, 4
    la $a0, msg_n1
    syscall

    li $v0, 5
    syscall
    move $t1, $v0

    li $v0, 4
    la $a0, msg_n2
    syscall

    li $v0, 5
    syscall
    move $t2, $v0

    jr $ra

mostrar_resultado:
    li $v0, 4
    la $a0, msg_result
    syscall

    li $v0, 1
    move $a0, $t3
    syscall

    li $v0, 11
    li $a0, 10
    syscall

    jr $ra

sair:
    li $v0, 4
    la $a0, msg_fim
    syscall

    li $v0, 10
    syscall
