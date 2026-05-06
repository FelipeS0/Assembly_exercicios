.data
     msg1: .asciiz "\nQual a base do retângulo?"
     msg2: .asciiz"\nQual a altura do retângulo?"
     msg3: .asciiz"\nO valor da área é: "


.text
     main:
      li $v0, 4
      la $a0, msg1
      syscall
      
      li $v0, 5
      syscall
      add $t0, $v0, 0
      
      li $v0, 4
      la  $a0, msg2
      syscall
      
      li, $v0, 5
      syscall
      add $t1, $v0, 0
      
      mul $t2, $t0, $t1
      
      li $v0, 4
      la $a0, msg3
      syscall
      li $v0, 1
      add $a0, $t2, 0
      syscall
      
      
      
      