.386
.model flat, stdcall
.stack 4096

ExitProcess PROTO, dwExitCode:DWORD

.data
val1 DWORD ?

.code
fib PROC
	push ebp ;create new stack
	mov ebp,esp ;create new stack
	sub esp,TYPE DWORD*1 ;create local variables
	
	cmp DWORD PTR [ebp + 8],1 ;stops when paramater/recursinve local is equal to one

	je L1
	;mov eax,1 ;initialize eax in the function instead, which calls it n - 1 times
	push eax 
	mov eax,[ebp + 8]
	dec eax ;decrements and the local variable 
	mov [ebp - 4],eax 
	pop eax
	call fib ;makes the local variable as the new paramater.

	L1:
	mul DWORD PTR [ebp + 8] ;recusive exit returns to eax

	add esp,TYPE DWORD*1 ;delete local variables
	pop ebp ;return to old stack
	ret
fib ENDP

main PROC
	
	mov val1,6 ;initialization
	mov eax,1 

	mov ebp,esp
	push val1 ;Push Paramaters
	call fib
	sub esp,TYPE DWORD*1

	;mov eax,1 ;redundant
	INVOKE ExitProcess, eax
main ENDP

END main        ;specify the program's entry point
