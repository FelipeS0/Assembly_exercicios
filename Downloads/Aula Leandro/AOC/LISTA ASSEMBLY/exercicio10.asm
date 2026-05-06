.data
   msg1: .asciiz"\nQual o primeiro número"
   msg2: .asciiz"\nQual o segundo número"
   msg3: .asciiz"\nO resultado da divisão é:"
   
.text
   main: 
#primeiro número
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   add $t0, $v0, 0
   
#segundo número 
   li $v0, 4
   la $a0 msg2
   syscall 
   li $v0, 5
   syscall
   add $t1, $v0, 0

  bgt $t1, $t0, corrigir
  j calculo
corrigir:
#tirar o maior do $t1 e jogar pro $t0
add $t2, $t1, 0
sub $t1, $t1, $t1
add $t1, $t0, 0
sub $t0, $t0, $t0
add $t0, $t2, 0

calculo:
#cálculo da divisão
div $t0, $t1
mflo $t2
 li $v0, 4
 la $a0,  msg3
 syscall
 li $v0, 1
 add $a0, $t2, 0
 syscall