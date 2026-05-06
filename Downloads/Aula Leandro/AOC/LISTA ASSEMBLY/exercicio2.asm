.data
   msg1: .asciiz"\nQual a quantidade de camisetas pequenas?"
   msg2: .asciiz"\nQual a quantidade de camisetas médias?"
   msg3: .asciiz"\nQual a quantidade de camisetas grandes?"
   msg4: .asciiz"\n o valor total arrecadado ficou:"

.text
 main:
 # camiseta pequena
   li $v0, 4
   la $a0, msg1
   syscall
   
   li $v0, 5
   syscall
   mul $t0, $v0, 10
 
# camiseta média
   li $v0, 4
   la $a0, msg2
   syscall
   
   li $v0, 5
   syscall
   mul  $t1, $v0, 12
   
# camiseta grande   
   li $v0, 4
   la $a0,msg3
   syscall
   
   li $v0, 5
   syscall
   mul $t2, $v0, 15
   
# cálculo
   add $t3, $t0, $t1
   add $t4, $t3, $t2
   
   li $v0, 4
   la $a0, msg4
   syscall
   li $v0, 1
   add $a0, $t4, 0
   syscall
   