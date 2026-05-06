.data
   msg1: .asciiz"\nQual o valor de N?"
   msg2: .asciiz"\nResultado:"
   
.text
main:
#Variavel A
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   add $t0, $v0, 0
   
   rem $t1, $t0, 2
   beq $t1, 0, par
   j impar
# variáveis 
par: 
   add $t2, $t0, 5
   j final
   
impar:
   add $t2, $t0, 8
   
final:
   li $v0, 4
   la $a0, msg1 
   syscall
   li $v0, 1
   add $a0, $t2, 0
   syscall