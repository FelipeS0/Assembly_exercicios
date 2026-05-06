.data
   msg1: .asciiz"\nQual o seu total de horas trabalhadas?"
   msg2: .asciiz"\nQual o seu total de horas extras?"
   msg3: .asciiz"\nQual o valor do desconto?"
   msg4: .asciiz"\nO seu salário bruto é:"
   msg5: .asciiz"\nE o seu salário líquido é:"
   
.text
main:
# Cálculo de horas trabalhadas   
   li $v0, 4
   la $a0, msg1
   syscall
   li $v0, 5
   syscall
   mul, $t0, $v0, 10
   
# Cálculo de horas extras   
   li $v0, 4
   la $a0, msg2 
   syscall
   li $v0, 5
   syscall
   mul $t1, $v0, 15
   
# cálculo do total
   li $v0, 5
   add $t2, $t0, $t1
  
      
# Desconto 
 li, $t5, 100
  li $v0, 4
  la $a0, msg3
  syscall
  li $v0, 5
  syscall
  add $t3, $v0, 0
  mul $t4, $t2, $t3
  div $t4, $t5
  mflo $t6
  sub $t4, $t2, $t6


  
# Salário Bruto 
  li $v0, 4
  la $a0, msg4
  syscall
  li $v0, 1
  add $a0, $t2, 0
  syscall
  
# Salário Líquido 
  li $v0, 4
  la $a0, msg5
  syscall
  li $v0, 1
  add $a0, $t4, 0
  syscall   
   
    