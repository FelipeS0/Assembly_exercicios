.data
msg1: .asciiz"\nQual a  altura da pessoa atual? (em cm)"
msg2: .asciiz"\nA menor altura é: "
msg3: .asciiz"\nA maior altura é: "
msg4: .asciiz"\n"
.text
li $t4, 15
li $t3, 0
li $t5, 1
li $t2, 0
li $t1, 200
li $t7,  0
li $t6, 0
main:
#loop de altura
  li $v0, 4
  la $a0, msg1
  syscall
  li $v0, 5
  syscall 
  add $t0, $v0, 0
  
  beq $t6, $t7, inicial
  blt $t0, $t1, menor
  bgt $t0, $t2, maior
  j contador
  
inicial:
    add $t1, $t0, 0   
    add $t2, $t0, 0  
    li $t6, 1      
    j contador  
    
menor:
  mul $t1, $t0, 0
  add $t1, $t0, 0
  j contador 
  
maior:
  mul $t2, $t0, 0
  add $t2, $t0, 0  
  j contador
  
contador:
add $t3, $t3, $t5
blt $t3, $t4, main
j final

final:
#mostra o menor
li $v0, 4
la $a0, msg2
syscall
li $v0, 1
add $a0, $t1, 0
syscall
li $v0, 4
la $a0, msg4
syscall
#mostra o maior
li $v0, 4
la $a0, msg3 
syscall
li $v0, 1
add $a0, $t2, 0
syscall
  