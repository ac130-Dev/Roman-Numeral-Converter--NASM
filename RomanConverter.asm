	%include "CPsub64.inc"
	%include "Macros_CPsub64.inc"
	
	global main
	
	%define stack_size 8
	
	section .text

main:
	mov r15, rdi	;Number of args
	jmp read_args



loop_print:				
	cmp r12, r15		;for (int i= 0; i<= args; i++)
	je Done
	mov rdx, [rsi + stack_size * r12]
	call WriteString					;printing loop 
	mov rdx, space
	call WriteString
	mov rdx, equal
	call WriteString
	mov rdx, space
	call WriteString
	mov rax, rbx
	call WriteInt
	call Crlf
    inc r12
	jmp loop_print


	mov r14, 1
read_args:
	mov rsi, [rsi + stack_size *r14]			;Nested Loop to reach each roman in each argument
	cmp rsi, 0
	je End1
	
Read_Loop:						;Iterate through each letter in argument

    mov al, [rsi]
	cmp al, 0
    je loop_print
	call roman_to_decimal

	mov r8, rax

    mov al, [rsi+1]
	call roman_to_decimal
	mov r9, rax
	
	cmp r8, r9
	jl subtract						;subtract if 1st roman is less than second 

addition:
	add rbx, r8
	jmp continue
	
subtract:
	sub rbx, r8 

continue:
    inc rsi
    jmp Read_Loop
Done:
	mov r12, 0
	inc r14
	jmp read_args
	

roman_to_decimal: 

    cmp al, 'I'
    je is_one

    cmp al, 'V'
    je is_five

    cmp al, 'X'
    je is_ten

    cmp al, 'L'
    je is_fifty
	
	cmp al, 'C'
	je is_hundred
	
	cmp al, 'D' 
	je is_fivehundred
	
	cmp al, 'M'
	je is_thousand
	
is_one:
    mov rax, 1
    jmp Read_Loop

is_five:
    mov rax, 5
    jmp Read_Loop
	
is_ten:
	mov rax, 10
	jmp Read_Loop
	
is_fifty:
	mov rax, 50
	jmp Read_Loop
	
is_hundred:
	mov rax, 100
	jmp Read_Loop
	
is_fivehundred:
	mov rax, 500
	jmp Read_Loop

is_thousand:
	mov rax, 1000
	jmp Read_Loop
	
	
End1: 
	Exit
	
	section .data
	
		equal: db " = ", 0
		space: db " ", 0
