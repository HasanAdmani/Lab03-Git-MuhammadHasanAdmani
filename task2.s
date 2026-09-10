.text
.globl main
    main:
    #initialisation
    addi x10,x0,11  #g
    addi x11,x0,12  #h
    addi x12,x0,13  #i
    addi x13,x0,14  #j

    li x18,1
    li x19,2
    li x20,3

    #pushing temps to stack
    addi sp, sp,-12  #push 
    sw x18,0(sp)
    sw x19,4(sp)
    sw x20,8(sp)

    #operations
    add x18,x10,x11  #add g and h
    
    add x19,x12,x13     #add i and j
    
    sub x20,x18,x19     #subtracting
    
    addi x11,x20,0
    li x10,1    # using 1 OS integer print signal
    ecall

    #poping out
    lw x18,0(sp)
    lw x19,4(sp)
    lw x20,8(sp)
    addi sp,sp,12
    
    exit:
        j exit


    

