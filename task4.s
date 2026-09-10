.text
.globl main
    main:
    #initialisation
    li x10, 0x300       # array x
    li x11, 0x200       # array y
    
    #testing values for array y
    li t0, 65           
    sb t0, 0(x11)       
    li t1, 66           
    sb t1, 1(x11)       
    sb x0, 2(x11)       # y[2]= '\0' null terminator
    
    #calling strcpy
    jal x1, strcpy
    
    j exit

    #defining function
    strcpy:
        #pushing temps to stack
        addi sp, sp, -4
        sw x19, 0(sp)

        li x19, 0           # i = 0

        loop:
            add x6, x11, x19
            lb x7, 0(x6)        # load y[i] into x7

            add x5, x10, x19
            sb x7, 0(x5)        # y[i] into x[i]

            beq x7, x0, end_strcpy # check for null

            addi x19, x19, 1    # i += 1
            j loop              # next

        end_strcpy:
            #poping out
            lw x19, 0(sp)       # restore x19
            addi sp, sp, 4      # pop
            jalr x0, 0(x1)      # goes back

    exit:
        j exit