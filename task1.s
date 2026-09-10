.text
.globl main
    main:
    li  x10,5 #value of a 
    li x11,5 #value of b

    jal x1,sum  #calling sum
    addi x11,x10,0  #moving output to x11
    li x10,1    # using 1 OS integer print signal
    ecall # going to os
    j exit
    #defining function
    sum:
        add x10,x11,x10 #sums
        jalr x0,0(x1)   #goes to return address after call
    exit:
        j exit