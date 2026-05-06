.data
   msg1: .asciiz"\nQual o valor?"
   msg2: .asciiz"\nO seu resultado é:"
   
.text
main:
#Pegar o valor 

   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   add $t0, $v0, 0
   bge $t0, $t1, positivo
   blt $t0, $t1, negativo
   
#maior que 0
positivo:
   mul $t1, $t0, 2
   j final
   
negativo:
   mul $t1, $t0, 3

final: 
   li $v0, 4
   la $a0, msg2
   syscall
   li $v0, 1
   add $a0, $t1, 0
   syscall