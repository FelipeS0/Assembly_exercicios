.data 
   msg1:.asciiz"/nQual o primeiro número?"
   msg2:.asciiz"\nQual o segundo número?"
   msg3:.asciiz"\nO valor dos números divididos é:"
  
.text
main: 
#Primeiro número
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   add $t0, $v0, 0
   
#Segundo número
enquanto:
   li $v0, 4
   la $a0, msg2
   syscall
   li $v0, 5
   syscall
   add $t1, $v0, 0
   ble $t1, $t2, enquanto
   
#cálculos
calculo: 
   div $t0, $t1
   mflo $t2
   li $v0, 4
   la $a0, msg3
   syscall
   li $v0, 1
   add $a0, $t2, 0
   syscall