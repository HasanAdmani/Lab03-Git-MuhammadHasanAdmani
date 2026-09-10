.text
.globl main
    main:
    li x10,0x200    #array address
    li x11,2 #k=2

    #testing values in array
    li t0,55
    sw t0,8(x10) #v[2]=55
    li t1,56
    sw t1,12(x10) #v[3]=56

    #calling swap 
    jal x1,swap

    j exit

    swap:
    slli x6,x11,2 # k*4
    add x6, x10,x6 #v[k]

    lw x5, 0(x6)    #store v[k]
    lw x7,4(x6)     #store v[k+1]

    #swap
    sw x7, 0(x6)
    sw x5, 4(x6)
    jalr x0,0(x1)

    exit:
        j exit
