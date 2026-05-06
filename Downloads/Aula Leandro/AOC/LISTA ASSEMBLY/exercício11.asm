.data 
  msg1: .asciiz"\nQual o número a ser colocado?"
  msg2: .asciiz"\nUm número negativo foi colocado, processo encerrado"
  msg3: .asciiz"\nO total de números entre 0-25 foram:"
  msg4: .asciiz"\nO total de números entre 26-50 foram:"
  msg5: .asciiz"\nO total de números entre 51-75 foram:"
  msg6: .asciiz"\nO total de números entre 76-100 foram:"
  msg7:  .asciiz"\n"
.text

 li $s1, 25
 li $s2, 50
 li $s3, 75
 li $k0, 100
 li $s0, 0
 li $s4, 1
 li $t5, 1
 li $t9, 0          
 li $t8, 0        
 li $t7, 0         
 li $t6, 0          

main:
 li $v0, 4
 la $a0, msg1
 syscall
 li $v0, 5
 syscall 
 add $t0, $v0, 0
 
 blt $t0, $s0, final
 bge $t0, $s4, enquanto1
 
 enquanto1:
 #0-25
bge $t0, $s4, validador1

enquanto2:
#26-50
bge $t0, $s1, validador2

enquanto3:
#51-75
bge $t0, $s2, validador3

enquanto4:
#76-100
bge $t0, $s3, validador4

validador1:
#valida o número entre 0 e 25
ble $t0, $s1, soma1

validador2:
#valida o número entre 26 e 50
ble $t0, $s2, soma2

validador3:
#valida o número entre 51 e 75
ble $t0, $s3, soma3 

validador4:
#valida o número entre 76 e 100
ble $t0, $k0, soma4

soma1:
#faz a soma de 1 a quantidade entre 0-25 em uma $t
add $t9, $t9, $t5
j main

soma2:
#faz a soma de 1 a quantidade entre 26-50 em uma $t
add $t8, $t8, $t5
j main

soma3:
#faz a soma de 1 a quantidade entre 51-75 em uma $t
add $t7, $t7, $t5
j main

soma4:
#faz a soma de 1 a quantidade entre 76-100 em uma $t
add $t6, $t6, $t5
j main

final:
#imprime a mensagem do final
li $v0, 4
la $a0, msg2
syscall
li $v0, 4
la  $a0, msg7
syscall
#imprime os valores entre 0-25
li $v0, 4
la $a0, msg3
syscall
li $v0, 4
la  $a0, msg7
syscall
li $v0, 1
add $a0, $t9, 0
syscall
li $v0, 4
la  $a0, msg7
syscall
#imprime os valores entre 26-50
li $v0, 4
la $a0, msg4
syscall
li $v0, 4
la  $a0, msg7
syscall
li $v0, 1
add $a0, $t8, 0
syscall
li $v0, 4
la  $a0, msg7
syscall
#imprime os valores entre 51-75
li $v0, 4
la $a0, msg5
syscall
li $v0, 4
la  $a0, msg7
syscall
li $v0, 1
add $a0, $t7, 0
syscall
li $v0, 4
la  $a0, msg7
syscall
#Imprime os valores entre 76-100
li $v0, 4
la $a0, msg6
syscall
li $v0, 4
la  $a0, msg7
syscall
li $v0, 1
add $a0, $t6,  0
syscall
li $v0, 4
la  $a0, msg7
syscall



