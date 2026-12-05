; UNIVERSIDAD DE SAN CARLOS DE GUATEMALA
; FACULTAD DE INGENIERIA
; ARQUITECTURA DE COMPUTADORES Y ENSAMBLADORES 1
; PRIMER SEMESTRE
; PRACTICA 3
; WILLIAM FERNANDO VALLADARES MUÑOZ
; 201314510
; NASM

;======================================================================|
;						M 	A 	C 	R 	O 	S	   				       |
;======================================================================|

%macro write_reporte_ln 3
	push eax
	push ebx
	push ecx
	push edx

	mov dx, %1 		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 01h 			; acceso en modo escritura
	int 21h				; interrupcion DOS

	mov bx, ax 			; se guarda el puntero del archivo retornado de la funcion

    mov ah, 42h  ; "lseek"
    mov al, 2    ; position relative to end of file
    mov cx, 0    ; offset MSW
    mov dx, 0    ; offset LSW
    int 21h
    jc Error_Creacion

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, %2
	mov dx, %3 			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Creacion

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, LCRLF
	mov dx, CRLF			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Creacion

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 				; interrupcion DOS

	jc Error_Creacion

	pop edx
	pop ecx
	pop ebx
	pop eax
%endmacro

%macro write_reporte 3
	push eax
	push ebx
	push ecx
	push edx

	mov dx, %1		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 01h 			; acceso en modo escritura
	int 21h				; interrupcion DOS

	mov bx, ax 			; se guarda el puntero del archivo retornado de la funcion

    mov ah, 42h  ; "lseek"
    mov al, 2    ; position relative to end of file
    mov cx, 0    ; offset MSW
    mov dx, 0    ; offset LSW
    int 21h
    jc Error_Escribir_Admin

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, %2
	mov dx, %3 			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Escribir_Admin

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 				; interrupcion DOS

	jc Error_Escribir_Admin

	pop edx
	pop ecx
	pop ebx
	pop eax
%endmacro

%macro write_archivo_ln 2
	push eax
	push ebx
	push ecx
	push edx

	mov dx, Fnombre2 		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 01h 			; acceso en modo escritura
	int 21h				; interrupcion DOS

	mov bx, ax 			; se guarda el puntero del archivo retornado de la funcion

    mov ah, 42h  ; "lseek"
    mov al, 2    ; position relative to end of file
    mov cx, 0    ; offset MSW
    mov dx, 0    ; offset LSW
    int 21h
    jc Error_Creacion

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, %1
	mov dx, %2 			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Creacion

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, LCRLF
	mov dx, CRLF			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Creacion

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 				; interrupcion DOS

	jc Error_Creacion

	pop edx
	pop ecx
	pop ebx
	pop eax
%endmacro

%macro write_archivo 2
	push eax
	push ebx
	push ecx
	push edx

	mov dx, Fnombre2 		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 01h 			; acceso en modo escritura
	int 21h				; interrupcion DOS

	mov bx, ax 			; se guarda el puntero del archivo retornado de la funcion

    mov ah, 42h  ; "lseek"
    mov al, 2    ; position relative to end of file
    mov cx, 0    ; offset MSW
    mov dx, 0    ; offset LSW
    int 21h
    jc Error_Escribir_Admin

	mov ah, 40h 			; funcion 40, escribir un archivo
	mov cl, %1
	mov dx, %2 			; preparacion del texto a escribir
	int 21h 			; interrupcion DOS
	
	jc Error_Escribir_Admin

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 				; interrupcion DOS

	jc Error_Escribir_Admin

	pop edx
	pop ecx
	pop ebx
	pop eax
%endmacro

;======================================================================|
;							M 	A 	I 	N 						       |
;======================================================================|

ORG	100h

call Insert_Administrador

Inicio:
	call Encabezado 			; imprimir encabezado
	call Menu 					; imprimir menu
	call GetCh					; leer caracter de seleccion 

	cmp al, '1'					; es 1?
	je Ingresar					; iniciar sesion

	cmp al, '2'					; es 2?
	je Registrar				; registrar usuario

	cmp al, '3' 				; es 3?
	je Fin 						; salir

	jmp Inicio 					; repetir ciclo

	Inicio_Win:
		call Encabezado

		mov dx, Delm
		call Writeln
		mov dx, MsgWin
		call Writeln
		
		call Menu
		call GetCh					; leer caracter de seleccion 

		cmp al, '1'					; es 1?
		je Ingresar					; iniciar sesion

		cmp al, '2'					; es 2?
		je Registrar				; registrar usuario

		cmp al, '3' 				; es 3?
		je Fin 						; salir

		jmp Inicio 					; repetir ciclo
			
	Fin:
		mov ah, 4ch				; funcion 4C, finalizar ejecucion
		int 21h					; interrupcion DOS

;======================================================================|
;								C 	O 	D 	E	  				       |
;======================================================================
    ;wait for vsync ( retraso vertical ) 

VSync: 
    mov dx,03dah

    WaitNotVSync: ;wait to be out of vertical sync
	    in al,dx
	    and al,08h
	    jnz WaitNotVSync
	  
	WaitVSync: ;wait until vertical sync begins
	    in al,dx
	    and al,08h
	    jz WaitVSync

    ret

;======================================================================
    ; Esta funcion causa retardos de un micro segundo = 1/1 000 000

Delay:
	push cx
	push dx
	push ax
	push bx

	mov cx,0000h ; tiempo del delay
	mov dx, [retardo] ; tiempo del delay

	mov ah , 86h
	int 15h

	call VSync

	pop bx
	pop ax
	pop dx
	pop cx

	ret    

;======================================================================
	; funcion Clean
	; limpia la memoria de video

Clean:
	push ax

	mov es, word[startaddr]		;put segment address in es
	mov di, 0					;row 0
	add di, 0					;column 0
	mov cx, 64000				;loop counter
	mov ax, 0					;cannot do mem-mem copy so use reg

	Refresh:
		mov [es:di], ax	;set pixel to colour
		inc di			;move to next pixel
	loop Refresh

	pop ax
	ret

;======================================================================
	; funcion Coordinacion
	; coloca la cola y cabeza de la Serpiente acorde a la direccion

Coordinacion:
	mov dl, byte[direccion]

    cmp dl, 0
    je Coor_Derecha
    cmp dl, 1
    je Coor_Izquierda
    cmp dl, 2
    je Coor_Arriba
    cmp dl, 3
    je Coor_Abajo

    Coor_Derecha:
		add ax, 5
		jmp Coordinacion_End

    Coor_Izquierda:
		sub ax, 5
    	jmp Coordinacion_End

    Coor_Arriba:
		sub bx, 5
		jmp Coordinacion_End

    Coor_Abajo:
		add bx, 5
    	jmp Coordinacion_End

    Coordinacion_End:
    	call Colision
		ret

;======================================================================
	; funcion Dificultad
	; maneja la dificultad del juego

Dificultad:
	mov cx, [retardo]
	sub cx, 03000h
	mov [retardo], cx

	mov cl, [nivel]
	inc cl
	mov [nivel], cl

	cmp cl, 4
	je win

	mov cl, [puntosFinal]

	call Status_Puntos

	cmp cl, 10
	je nn1
	cmp cl, 20
	je nn2
	jmp nnn

	nn1:
		call Arena2
		ret

	nn2:
		call Arena3
		ret

	nnn:
		ret

	win:
		pop bx
		pop ax

		call Escribir_UserAdmin
		
		mov cl, 0
		mov [puntosFinal], cl
		mov cl, 0
		mov [puntosAux], cl
		mov cl, 2
		mov [puntos], cl
		mov cl, 0
		mov [fsec], cl
		mov [fmin], cl
		mov [fhour], cl
		mov [direccion], cl
		mov cl, 1
		mov [nivel], cl
		mov cx, 0ffffh
		mov [retardo], cx

		call Clean

		mov ah,00
		mov al,03
		int 10h

		mov ah,0ch
		mov al,0
		int 21h
		
		jmp Inicio_Win

;======================================================================
	; funcion Check_Fruit
	; verifica si comio una fruta

Check_Fruit:
	cmp ax, [fruitY]
	jne CF_N

	cmp bx, [fruitX]
	jne CF_N

	push ax
	push bx
	push cx

	mov cl, [puntos]
	inc cl
	mov [puntos], cl

	mov cl, [puntosAux]
	inc cl
	mov [puntosAux], cl

	mov cl, [puntosFinal]
	inc cl
	mov [puntosFinal], cl

	call Put_Random_Fruit

	mov cl, 1
	mov [auxFrut], cl

	call Status_Puntos

	xor ax, ax
	mov al, [puntosFinal]
	mov bl, 10
	div bl

	cmp ah, 0
	jne end_check

	call Dificultad


	end_check:
		pop cx
		pop bx
		pop ax

		ret

	CF_N:
		mov cl, 0
		mov [auxFrut], cl
		ret

;======================================================================
	; funcion Put_Random_Fruit
	; coloca la fruta en forma random

Put_Random_Fruit:
	mov ch, 0
	mov cl, [posIndex]

	cmp cl, 18
	ja resetIndex

	jmp Index

	resetIndex:
		mov cl, 0
		mov [posIndex], cl

	Index:
		mov di, cx
		mov bx, [posFX+di]
		mov ax, [posFY+di]

		mov [fruitY], ax
		mov [fruitX], bx

		call Put_Fruit

		inc cl
		inc cl
		mov [posIndex], cl

		ret

;======================================================================
	; funcion Put_Fruit
	; coloca la fruta

Put_Fruit:
	push ax
	push bx
	push cx
	push dx

	mov cx,bx ; copiar bx a cx, para guardar temporalmente
    shl cx,8 ; desplazar 8 --> multiplicar 2^8=256
    shl bx,6 ; desplazar 6 --> multiplicar 2^6=64

    add bx,cx ; sumar bx mas cx para un total de 320

    add ax,bx ; sumar la coordenada x

	mov si, fruta1
	mov di, ax
	mov cx, 5
	cld 
	rep movsb

	mov si, fruta2
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, fruta3
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, fruta4
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, fruta5
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	pop dx
	pop cx
	pop bx
	pop ax

	ret

;======================================================================
	; funcion Put_Body
	; coloca el cuerpo de la Serpiente

Put_Body:
	push ax
	push bx
	push cx
	push dx

	mov cx,bx ; copiar bx a cx, para guardar temporalmente
    shl cx,8 ; desplazar 8 --> multiplicar 2^8=256
    shl bx,6 ; desplazar 6 --> multiplicar 2^6=64

    add bx,cx ; sumar bx mas cx para un total de 320

    add ax,bx ; sumar la coordenada x

	mov si, cuerpo1
	mov di, ax
	mov cx, 5
	cld 
	rep movsb

	mov si, cuerpo2
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cuerpo3
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cuerpo4
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cuerpo5
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	pop dx
	pop cx
	pop bx
	pop ax

	ret

;======================================================================
	; funcion Put_Head
	; coloca la cabeza de la Serpiente

Put_Head:
	push ax
	push bx
	push cx
	push dx

	mov cx,bx ; copiar bx a cx, para guardar temporalmente
    shl cx,8 ; desplazar 8 --> multiplicar 2^8=256
    shl bx,6 ; desplazar 6 --> multiplicar 2^6=64

    add bx,cx ; sumar bx mas cx para un total de 320

    add ax,bx ; sumar la coordenada x

	mov si, cabeza1
	mov di, ax
	mov cx, 5
	cld 
	rep movsb

	mov si, cabeza2
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cabeza3
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cabeza4
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cabeza5
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	pop dx
	pop cx
	pop bx
	pop ax

	ret

;======================================================================
	; funcion Put_Tail
	; coloca la cola de la Serpiente

Put_Tail:
	push ax
	push bx
	push cx
	push dx

	mov cx,bx ; copiar bx a cx, para guardar temporalmente
    shl cx,8 ; desplazar 8 --> multiplicar 2^8=256
    shl bx,6 ; desplazar 6 --> multiplicar 2^6=64

    add bx,cx ; sumar bx mas cx para un total de 320

    add ax,bx ; sumar la coordenada x

	mov si, cola1
	mov di, ax
	mov cx, 5
	cld 
	rep movsb

	mov si, cola2
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cola3
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cola4
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	mov si, cola5
	add di, 315
	mov cx, 5
	cld 
	rep movsb

	pop dx
	pop cx
	pop bx
	pop ax

	ret

;======================================================================
	; funcion Status_Tiempo
	; muestra el tiempo del juego

Status_Tiempo:
	push ax
	push bx
	push cx
	push dx

	mov ah, 2ch
	int 21h

	xor ax, ax
	mov bl, [sec]
	mov al, dh

	cmp al, bl
	jb segundo_menor

	sub al, bl
	jmp end_segundo

	segundo_menor:
		mov bh, 60
		sub bh, bl
		add al, bh

	end_segundo:
		mov [fsec], al

		cmp al, 00h
		jne write_tiempo1

		mov ch, [flagT1]
		cmp ch, 0
		jne write_tiempo3
		mov ch, 1
		mov [flagT1], ch

		mov cl, [fmin]
		inc cl 
		mov [fmin], cl

		cmp cl, 60
		jne write_tiempo2

		mov ch, [flagT2]
		cmp ch, 0
		jne write_tiempo3
		mov ch, 1
		mov [flagT2], ch

		mov byte[fmin], 0

		mov cl, [fhour]
		inc cl 
		mov [fhour], cl

		cmp cl, 24
		jne write_tiempo3

		mov byte[fhour], 0

	write_tiempo1:
		mov ch, 0
		mov [flagT1], ch

	write_tiempo2:
		mov ch, 0
		mov [flagT2], ch
	
	write_tiempo3:	
		mov ah, 02h
		mov bl, 15
		mov bh, 00
		mov dh, 0
		mov dl, 30
		int 10h

		xor ax, ax
		mov al, [fhour]
		call Start_Decs2

		mov al, ':'
		mov ah, 0eh        
		int 10h 

		xor ax, ax
		mov al, [fmin]
		dec al
		call Start_Decs2

		mov al, ':'
		mov ah, 0eh        
		int 10h 

		xor ax, ax
		mov al, [fsec]
		call Start_Decs2


	pop dx
	pop cx
	pop bx
	pop ax

	ret

;======================================================================
	; funcion Status_Puntos
	; muestra los puntos del juego

Status_Puntos:
	push eax
	push ebx
	push ecx
	push edx

	mov ah, 02h
	mov bl, 15
	mov bh, 00
	mov dh, 0
	mov dl, 13
	int 10h
	mov al, 'N'
	mov ah, 0eh        
    int 10h        
	mov al, [nivel]
	add al, '0'
	mov ah, 0eh        
    int 10h    

	mov ah, 02h
	mov bl, 15
	mov bh, 00
	mov dh, 0
	mov dl, 22
	int 10h

	xor eax, eax
	mov al, [puntosFinal]
	
	call Start_Decs

	pop edx
	pop ecx
	pop ebx
	pop eax

	ret

;======================================================================
	; funcion Start_Decs5
	; funcion que convierte un numero hexadecimal a decimal
	; ademas escribe en el archivo de reportes por tiempo

Start_Decs5:
	push eax
	push ebx
	push ecx
	push edx
	push di

	mov di, 00h

	Get_Decs5:
		inc di 							; incrementar indice
		 
		xor edx, edx 					; limpiar registro
		mov edx, 0 						; inicializacion
		and edx, 0xffffffff 			; filtro
		
		mov ebx, 10 					; asignar 10 (0Ah) al registro
		div ebx 						; ejecutar division

		push edx 						; guardar en la pila el digito en decimal

		cmp eax, 0						; es el resultado 0 ?
		je Pop_Digits5					; si no es 0 repetir la conversion

		jmp Get_Decs5					; saltar

		Pop_Digits5:

			pop eax 					; sacar de la pila el digito decimal

			add eax, '0'
			
			mov byte[charbuffer], al
			write_reporte Fnombre4, 1, charbuffer

			mov dl, al
			call WriteCh

			dec di 	 					; decrementar indice
			
			cmp di, 0 					; el indice es 0?
			je Fin_Get_Decs5

			jmp Pop_Digits5				; saltar

		Fin_Get_Decs5:
			
			pop di 
			pop edx
			pop ecx
			pop ebx
			pop eax
			
			ret 						; return

;======================================================================
	; funcion Start_Decs4
	; funcion que convierte un numero hexadecimal a decimal
	; ademas escribe en el archivo de reportes por puntos

Start_Decs4:
	push eax
	push ebx
	push ecx
	push edx
	push di

	mov di, 00h

	Get_Decs4:
		inc di 							; incrementar indice
		 
		xor edx, edx 					; limpiar registro
		mov edx, 0 						; inicializacion
		and edx, 0xffffffff 			; filtro
		
		mov ebx, 10 					; asignar 10 (0Ah) al registro
		div ebx 						; ejecutar division

		push edx 						; guardar en la pila el digito en decimal

		cmp eax, 0						; es el resultado 0 ?
		je Pop_Digits4					; si no es 0 repetir la conversion

		jmp Get_Decs4					; saltar

		Pop_Digits4:

			pop eax 					; sacar de la pila el digito decimal

			add eax, '0'
			
			mov byte[charbuffer], al
			write_reporte Fnombre3, 1, charbuffer

			mov dl, al
			call WriteCh

			dec di 	 					; decrementar indice
			
			cmp di, 0 					; el indice es 0?
			je Fin_Get_Decs4

			jmp Pop_Digits4				; saltar

		Fin_Get_Decs4:
			
			pop di 
			pop edx
			pop ecx
			pop ebx
			pop eax
			
			ret 						; return

;======================================================================
	; funcion Start_Decs4
	; funcion que convierte un numero hexadecimal a decimal
	; funcion que ademas escribe en un archivo los numeros

Start_Decs3:
	mov di, 00h

	Get_Decs3:
		inc di 							; incrementar indice
		 
		xor edx, edx 					; limpiar registro
		mov edx, 0 						; inicializacion
		and edx, 0xffffffff 			; filtro
		
		mov ebx, 10 					; asignar 10 (0Ah) al registro
		div ebx 						; ejecutar division

		push edx 						; guardar en la pila el digito en decimal

		cmp eax, 0						; es el resultado 0 ?
		je Pop_Digits3					; si no es 0 repetir la conversion

		jmp Get_Decs3 					; saltar

		Pop_Digits3:

			pop eax 					; sacar de la pila el digito decimal

			add eax, '0'
			
			mov byte[charbuffer], al

			write_archivo 1, charbuffer 

			dec di 	 					; decrementar indice
			
			cmp di, 0 					; el indice es 0?
			je Fin_Get_Decs3

			jmp Pop_Digits3				; saltar

		Fin_Get_Decs3:
			
			ret 						; return

;======================================================================
	; funcion Start_Decs2
	; funcion que convierte un numero hexadecimal a decimal y lo imprime
	; funcion que ademas escribe en modo grafico los numeros

Start_Decs2:
	mov di, 00h

	cmp eax, 10
	jae Get_Decs2

	push eax
	mov bl, 15
	mov eax, '0'
	mov ah, 0eh        
	int 10h 
	pop eax

	Get_Decs2:
		inc di 							; incrementar indice
		 
		xor edx, edx 					; limpiar registro
		mov edx, 0 						; inicializacion
		and edx, 0xffffffff 			; filtro
		
		mov ebx, 10 					; asignar 10 (0Ah) al registro
		div ebx 						; ejecutar division

		push edx 						; guardar en la pila el digito en decimal

		cmp eax, 0						; es el resultado 0 ?
		je Pop_Digits2					; si no es 0 repetir la conversion

		jmp Get_Decs2 					; saltar

		Pop_Digits2:

			pop eax 					; sacar de la pila el digito decimal

			mov bl, 15
			add eax, '0'
			mov ah, 0eh        
   			int 10h 

			dec di 	
						; decrementar indice
			
			cmp di, 0 					; el indice es 0?
			je Fin_Get_Decs2

			jmp Pop_Digits2 				; saltar

		Fin_Get_Decs2:
			
			ret 						; return

;======================================================================
	; funcion Start_Decs1
	; funcion que convierte un numero hexadecimal a decimal y lo imprime
	; funcion que ademas escribe en modo grafico los numeros

Start_Decs:
	mov di, 00h

	cmp eax, 100
	jae Get_Decs

	push eax
	mov bl, 15
	mov eax, '0'
	mov ah, 0eh        
	int 10h 
	pop eax

	cmp eax, 10
	jae Get_Decs

	push eax
	mov bl, 15
	mov eax, '0'
	mov ah, 0eh        
	int 10h 
	pop eax

	Get_Decs:
		inc di 							; incrementar indice
		 
		xor edx, edx 					; limpiar registro
		mov edx, 0 						; inicializacion
		and edx, 0xffffffff 			; filtro
		
		mov ebx, 10 					; asignar 10 (0Ah) al registro
		div ebx 						; ejecutar division

		push edx 						; guardar en la pila el digito en decimal

		cmp eax, 0						; es el resultado 0 ?
		je Pop_Digits 					; si no es 0 repetir la conversion

		jmp Get_Decs 					; saltar

		Pop_Digits:

			pop eax 					; sacar de la pila el digito decimal

			mov bl, 15
			add eax, '0'
			mov ah, 0eh        
   			int 10h 

			dec di 	
						; decrementar indice
			
			cmp di, 0 					; el indice es 0?
			je Fin_Get_Decs

			jmp Pop_Digits 				; saltar

		Fin_Get_Decs:
			
			ret 						; return

;======================================================================
	; funcion Status
	; prepara el status del juego

Status:
	push ax
	push bx

	mov ah, 2ch
	int 21h
	mov [sec], dh

	mov ah, 02h
	mov bl, 15
	mov bh, 00
	mov dh, 0
	mov dl, 22
	int 10h
	xor eax, eax
	mov al, [puntosFinal]
	call Start_Decs   

	mov ah, 02h
	mov bl, 15
	mov bh, 00
	mov dh, 0
	mov dl, 13
	int 10h
	mov al, 'N'
	mov ah, 0eh        
    int 10h        
	mov al, [nivel]
	add al, '0'
	mov ah, 0eh        
    int 10h     

	mov ah, 02h
	mov bl, 15
	mov bh, 00
	mov dh, 0
	mov dl, 2
	int 10h

	mov di, 00h

	Status_Usuario:
		mov al, [userInfo+di]	; capturar el caracter segun el indice

		cmp al, ','			; el caracter es "," ?
		je Fin_Status_Usuario

		mov ah, 0eh        
   		int 10h        

		inc di
		jmp Status_Usuario

	Fin_Status_Usuario:

	    pop bx
	    pop ax

		ret

;======================================================================
	; funcion Arena3
	; prepara la arena del juego en nivel 3

Arena3:
	push ax

	mov es, word[startaddr]		;put segment address in es
	mov di, 22400		;row 70
	add di, 80			;column 80
	mov cx, 60			;loop counter
	mov ax, 15		;cannot do mem-mem copy so use reg
	
	vplot11:
		mov [es:di],ax
		add di, 320			;mov down a pixel
	loop vplot11

	mov di, 22400		;row 10
	add di, 240			;column 160
	mov cx, 60		;loop counter

	vplot22:
		mov [es:di],ax
		add di, 320			;mov down a pixel
	loop vplot22


	pop ax

	ret

;======================================================================
	; funcion Arena2
	; prepara la arena del juego en nivel 2

Arena2:
	push ax

	mov es, word[startaddr]		;put segment address in es
	mov di, 16000		;row 50
	add di, 50			;column 40
	mov cx, 220			;loop counter
	mov ax, 15		;cannot do mem-mem copy so use reg

	hplot11:
		mov [es:di], ax	;set pixel to colour
		inc di			;move to next pixel
	loop hplot11

	mov di, 48000		;row 150
	add di, 50			;column 40
	mov cx, 220		;loop counter

	hplot22:
		mov [es:di], ax	;set pixel to colour
		inc di			;move to next pixel
	loop hplot22


	pop ax

	ret

;======================================================================
	; funcion Arena
	; prepara la arena del juego en nivel 1

Arena:
	push ax

	mov es, word[startaddr]		;put segment address in es
	mov di, 2880		;row 9
	add di, 9		;column 10
	mov cx, 303			;loop counter
	mov ax, 15		;cannot do mem-mem copy so use reg

	hplot1:
		mov [es:di], ax	;set pixel to colour
		inc di			;move to next pixel
	loop hplot1

	mov di, 60800		;row 190
	add di, 9			;column 9
	mov cx, 303			;loop counter

	hplot2:
		mov [es:di], ax	;set pixel to colour
		inc di			;move to next pixel
	loop hplot2

	mov di, 3200		;row 10
	add di, 9			;column 9
	mov cx, 180			;loop counter

	vplot1:
		mov [es:di],ax
		add di, 320			;mov down a pixel
	loop vplot1

	mov di, 3200		;row 10
	add di, 311			;column 311
	mov cx, 180			;loop counter

	vplot2:
		mov [es:di],ax
		add di, 320			;mov down a pixel
	loop vplot2

	pop ax

	ret

;======================================================================
	; funcion Colision
	; verifica que no haya colisiones

Colision:
	push ax
	push bx
	push cx
	push dx

	mov cx,bx ; copiar bx a cx, para guardar temporalmente
    shl cx,8 ; desplazar 8 --> multiplicar 2^8=256
    shl bx,6 ; desplazar 6 --> multiplicar 2^6=64
    add bx,cx ; sumar bx mas cx para un total de 320
    add ax,bx ; sumar la coordenada x
	
	mov di, ax
	call Check_Colision
	cmp si, 1
	je si_hay

	add di, 320
	call Check_Colision
	cmp si, 1
	je si_hay
	
	add di, 320
	call Check_Colision
	cmp si, 1
	je si_hay
	
	add di, 320
	call Check_Colision
	cmp si, 1
	je si_hay
	
	add di, 320
	call Check_Colision
	cmp si, 1
	je si_hay

	jmp no_hay

	si_hay:
		mov si, 1

		pop dx
		pop cx
		pop bx
		pop ax

		ret

	no_hay:
		mov si, 0

		pop dx
		pop cx
		pop bx
		pop ax

		ret

;======================================================================
	; funcion Check_Colision
	; verifica las colisiones del juego

Check_Colision:
	push ax
	push bx
	push cx
	push dx
	push di

	mov cx, 5			;loop counter
	mov al, 10		;cannot do mem-mem copy so use reg

	colision_loop:
		mov ah, [es:di]
		cmp ah, al	;get pixel
		ja colision_yes
		inc di			;move to next pixel
	loop colision_loop

	jmp colision_no

	colision_yes:
		mov si, 1
		jmp colision_end

	colision_no:
		mov si, 0

	colision_end:
		pop di
		pop dx
		pop cx
		pop bx
		pop ax

		ret

;======================================================================
	; funcion Serpiente
	; Inicia el juego de Serpiente
	;bx= coordenada x
   	;ax= coordenada y

Serpiente:
	mov ah,00
	mov al,13h
	int 10h			;switch to 320x200 mode
	
	call Clean
	call Arena
	call Status
	call Put_Random_Fruit
	
	mov bx, 100
	mov ax, 160
	call Put_Tail

	call Coordinacion
	call Put_Body
	push ax
	push bx
	call Coordinacion
	call Put_Body
	push ax
	push bx
	call Coordinacion
	call Put_Head
	push ax
	push bx

	run:
		call Status_Tiempo
		call Check_Fruit
		call Coordinacion

		cmp si, 1
		je end

		call Put_Head

		mov [headX], bx
		mov [headY], ax

		xor cx, cx
		mov cl, [puntos]
		xor dx, dx
		mov dl, [puntosAux]
		add dl, cl

		mov cl, 0

		pop_run:
			cmp cl, [puntos]
			je pop_end

			pop bx
			pop ax
			call Put_Body

			mov di, dx

			mov [sX+di], bx
			mov [sY+di], ax

			inc cl
			dec dl 
			dec dl
			jmp pop_run

		pop_end:
			mov cl, [auxFrut]

			cmp cl, 1
			je frt

			pop bx
			pop ax

			call Put_Tail

		frt:
			mov cl, 0
			mov [auxFrut], cl

			mov di, 0
			mov cl, 0

		push_run:
			cmp cl, [puntos]
			je push_end

			mov bx, [sX+di]
			mov ax, [sY+di]
			push ax
			push bx

			inc cl
			inc di
			inc di
			jmp push_run


		push_end:
			mov bx, [headX]
			mov ax, [headY]

			push ax
			push bx

	call Delay


	call HasKey 			; hay tecla? 
    jz run				; no hay, saltar a mainLoop
 
 	push ax

    call GetCh3    			; si ay, leer cual es
    call ClearIn

    cmp ah,0x48
	je up

	cmp ah,0x4B
	je left
	
	cmp ah,0x4D
	je right
	
	cmp ah,0x50
	je down    

	right:
		pop ax
		cmp byte[direccion], 2
		jb run

		mov byte[direccion], 0

		jmp run

	left:
		pop ax
		cmp byte[direccion], 2
		jb run

		mov byte[direccion], 1

		jmp run

	up:
		pop ax
		cmp byte[direccion], 1
		ja run

		mov byte[direccion], 2

		jmp run

	down:
		pop ax
		cmp byte[direccion], 1
		ja run

		mov byte[direccion], 3

		jmp run

	end:
		pop ax

		xor cx, cx
		mov cl, [puntos]
		xor dx, dx
		mov dl, [puntosAux]
		add dl, cl

		mov cl, 0

		pop_run_fin:
			cmp cl, [puntos]
			je pop_end_fin

			pop bx
			pop ax

			inc cl
			jmp pop_run_fin

		pop_end_fin:
			pop bx
			pop ax


		call Escribir_UserAdmin
		
		mov cl, 0
		mov [puntosFinal], cl

		mov cl, 0
		mov [puntosAux], cl

		mov cl, 2
		mov [puntos], cl

		mov cl, 0
		mov [fsec], cl
		mov [fmin], cl
		mov [fhour], cl

		mov [direccion], cl

		mov cl, 1
		mov [nivel], cl

		mov cx, 0ffffh
		mov [retardo], cx

		call Clean

		mov ah,00
		mov al,03
		int 10h

		mov ah,0ch
		mov al,0
		int 21h
		
		jmp Inicio 

;======================================================================
	; funcion GetStats
	; Obtiene los datos de los usuarios en el registro

GetStats:
	mov dx, Fnombre2		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 00h 			; acceso en modo lectura
	int 21h					; interrupcion DOS

	jc Error_Stats		; saltar si hay error durante la lectura

	mov [handle], ax 		; se guarda el puntero del archivo retornado de la funcion

	mov ah, 3fh 			; funcion 3f, leer un archivo
	mov cx, 1000			; numero de bytes a leer
	mov dx, reporte			; preparacion del puntero donde almacenar el contenido
	mov bx, [handle] 		; preparacion del puntero del archivo abierto
	int 21h 				; interrupcion DOS

	mov di, 00h				; inicializacion de contador
	mov si, 00h
	mov cl, 00h
	mov ch, 00h
	mov ah, 00h

	Stat_Caracter:
		mov al, [reporte+di]	; capturar el caracter segun el indice

		cmp al, '$'			; el caracter es "$" ?
		je Fin_Stats

		cmp al, ';'			; el caracter es "\n" ?
		je Do_Stats

		cmp al, ','			; el caracter es "," ?
		je Do_Next
		jne Check_Stats
		
		jmp End_Check

		Do_Next:
			inc cl

			jmp End_Check

		Check_Stats:
			cmp cl, 1
			jb End_Check
			ja Stat_Score

			mov [repNivel+si], ax

			jmp End_Check

		Stat_Score:
			cmp cl, 2
			jne Stat_Time

			inc di						; decrementar indice
			mov al, [reporte+di]			; capturar el dato antes del numero

			cmp al, ','					; el caracter es "," ?
			je Es_Hexa1
			jne Es_Hexa2				; si no es "," saltar (tiene 2 digitos)

			Es_Hexa1:
				dec di
				mov al, [reporte+di] 	; capturar el primer digito
				sub al, '0' 			; pasarlo al ascci numerico

				jmp Add_Hexa 			; saltar para agregar

			Es_Hexa2:
				dec di
				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

			Add_Hexa:
				mov [repPuntos+si], ax

				jmp End_Check

		Stat_Time:
			mov al, [reporte+di]			; capturar el dato
			sub al, '0'

			mov bl, 60
			mul bl

			inc di
			inc di
			inc di

			mov bh, [reporte+di]
			cmp bh, ';'					; el caracter es ";" ?
			je Es_Time1
			jne Es_Time2				; si no es ";" saltar (tiene 2 digitos)

			Es_Time1:
				dec di
				mov bh, 0
				mov bl, [reporte+di] 	; capturar el primer digito
				sub bl, '0' 			; pasarlo al ascci numerico

				add ax, bx

				jmp Add_Time 			; saltar para agregar

			Es_Time2:
				dec di
					
				push ax

				mov ah, 0

				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

				pop bx

				add ax, bx

			Add_Time:
				mov word[repTiempo+si], ax


		End_Check:
			inc di

			jmp Stat_Caracter

		Do_Stats:
			xor dx, dx
			mov dl, ch
			mov [repIndiceP+si], dx
			mov [repIndiceT+si], dx
			
			mov cl, 00h
			inc ch
			inc di
			inc di
			inc di
			inc si
			inc si

			jmp Stat_Caracter

	Fin_Stats:
		dec ch
		mov [repCantidad], ch

		ret

	Error_Stats:
		ret

;======================================================================
	; funcion Buscar_User
	; busca entre los usuarios registrados el usuario ingresado

Buscar_User:
	mov dx, Fnombre1		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 00h 			; acceso en modo lectura
	int 21h					; interrupcion DOS

	jc Error_Leer_Datos		; saltar si hay error durante la lectura

	mov [handle], ax 		; se guarda el puntero del archivo retornado de la funcion

	mov ah, 3fh 			; funcion 3f, leer un archivo
	mov cx, 255				; numero de bytes a leer
	mov dx, buff 			; preparacion del puntero donde almacenar el contenido
	mov bx, [handle] 		; preparacion del puntero del archivo abierto
	int 21h 				; interrupcion DOS

	mov di, 00h		; inicializacion de contador
	mov si, 00h
	mov cl, 0

	Validar_Caracter:
		mov ah, [buff+di]	; capturar el caracter segun el indice

		cmp ah, '$'			; el caracter es "$" ?
		je Fin_Validar

		cmp ah, ','			; el caracter es "," ?
		je Do_Validacion

		cmp ah, 0ah			; el caracter es "\n" ?
		je Do_Refresh

		mov [tempbuff+si], ah
		inc si
		inc di
		jmp Validar_Caracter

	Do_Refresh:
		mov si, 00h
		inc di
		jmp Validar_Caracter

	Do_Validacion:
		mov byte[tempbuff+si], ','
		mov si, 00h

	Start_Validacion:
		mov al, [tempbuff+si]
		mov ah, [userInfo+si]

		cmp al, ','
		je Accept_Validar

		cmp al, ah
		jne Do_Refresh

		inc si
		jmp Start_Validacion

	Accept_Validar:
		cmp ah, ','
		jne Do_Refresh

		mov cl, 1
		ret

	Fin_Validar:
		ret

	Error_Leer_Datos:
		ret

;======================================================================
	; funcion Registrar
	; Solicita los datos de usuario y crea un nuevo usuario

Registrar:
	call Leer_Usuario
	
	push si
	call Buscar_User

	cmp cl, 1
	je Registrar_Repetido
	pop si

	call Leer_Password
	call Escribir_UserInfo

	call NewLine
	call NewLine

	mov dx, Msg3 		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	jmp Inicio
	
	Registrar_Repetido:
		pop si
		call NewLine
		call NewLine
		
		mov dx, Msg4 		; prepara el parametro de la cadena en DX
		call Writeln		; imprime la cadena mediante la funcion Writeln
	
		jmp Inicio

;======================================================================
	; funcion Verificar
	; Solicita los datos de usuario y los Verifica

Verificar:
	mov dx, Fnombre1		; prepara la ruta del archivo
	mov ah, 3dh 			; funcion 3d, abrir un archivo
	mov al, 00h 			; acceso en modo lectura
	int 21h					; interrupcion DOS

	jc Error_Verificar		; saltar si hay error durante la lectura

	mov [handle], ax 		; se guarda el puntero del archivo retornado de la funcion

	mov ah, 3fh 			; funcion 3f, leer un archivo
	mov cx, 255				; numero de bytes a leer
	mov dx, buff 			; preparacion del puntero donde almacenar el contenido
	mov bx, [handle] 		; preparacion del puntero del archivo abierto
	int 21h 				; interrupcion DOS

	mov di, 00h				; inicializacion de contador
	mov si, 00h
	mov cl, 0
	mov ch, 0

	Verificar_Caracter:
		mov ah, [buff+di]	; capturar el caracter segun el indice

		cmp ah, '$'			; el caracter es "$" ?
		je Fin_Verificar

		cmp ah, 0ah			; el caracter es "\n" ?
		je Do_Verificacion

		mov [tempbuff+si], ah
		inc si
		inc di
		jmp Verificar_Caracter

	Do_Update:
		inc ch

		mov si, 00h
		inc di
		jmp Verificar_Caracter

	Do_Verificacion:
		mov si, 00h

	Start_Verificacion:
		mov al, [tempbuff+si]
		mov ah, [userInfo+si]

		cmp al, ';'
		je Accept_Verificar

		cmp al, ah
		jne Do_Update

		inc si
		jmp Start_Verificacion

	Accept_Verificar:
		cmp ah, ';'
		jne Do_Update

		mov cl, 1
		ret

	Fin_Verificar:
		ret

	Error_Verificar:
		ret

;======================================================================
	; funcion Ingresar
	; Solicita los datos de usuario y los Verifica para ingresar

Ingresar:
	call Leer_Usuario
	call Leer_Password

	call Verificar

	cmp cl, 0
	je Ingresar_Error

	cmp ch, 0
	je Administrador

	jmp Serpiente

	Ingresar_Error:
		call NewLine
		call NewLine
		
		mov dx, Msg2 		; prepara el parametro de la cadena en DX
		call Writeln		; imprime la cadena mediante la funcion Writeln

		jmp Inicio

;======================================================================
	; funcion Archivo_Top_Tiempos
	; funcion que crea el reporte top 10 de tiempos

Archivo_Top_Tiempos:
	xor ax, ax

	mov dx, Fnombre4			; prepara la ruta del archivo
	mov ah, 3ch 				; funcion 3c, crear un archivo
	mov cx, 0					; crear un archivo normal
	int 21h						; interrupcion DOS

	jc Error_Creacion4 			; saltar si hay error durante la creacion

	mov bx, ax 					; se guarda el puntero del archivo retornado de la funcion

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 					; interrupcion DOS

	jc Error_Creacion4

	ret

	Error_Creacion4:
		call NewLine
		call NewLine
		mov dx, FWerror
		call Writeln

		ret

;======================================================================
	; funcion Archivo_Top_Puntos
	; funcion que crea el reporte top 10 de puntos

Archivo_Top_Puntos:
	xor ax, ax

	mov dx, Fnombre3			; prepara la ruta del archivo
	mov ah, 3ch 				; funcion 3c, crear un archivo
	mov cx, 0					; crear un archivo normal
	int 21h						; interrupcion DOS

	jc Error_Creacion3 			; saltar si hay error durante la creacion

	mov bx, ax 					; se guarda el puntero del archivo retornado de la funcion

	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 					; interrupcion DOS

	jc Error_Creacion3

	ret

	Error_Creacion3:
		call NewLine
		call NewLine
		mov dx, FWerror
		call Writeln

		ret

;======================================================================
	; funcion Top_Tiempos
	; funcion que hace un top 10 de tiempos

Top_Tiempos:
	mov si, 00h						; inicializacion de contador (indice del arreglo Input)
	mov di, 00h
	Inicio_Burbuja2:
		mov cl, 00h 			; inicializacion de registro flag, para utilizarlo como salida

	Algoritmo_Burbuja2: 	
		cmp di, [repCantidad] 		; es el indice igual a la cantidad de numeros?
		jae Reset_Burbuja2			; si es igual terminar y saltar

		mov ax, [repTiempo+si] 		; obtener el numero de la izquierda
		mov bx, [repTiempo+si+2] 	; obtener el numero de la derecha

		cmp bx, ax 			; es el numero de la derecha igual al de la izquierda?
		ja Ordenar_Burbuja2 		; si es mayor hacer burbuja
		jbe Actualizar_Burbuja2 		; si es menor o igual saltar
		
	Ordenar_Burbuja2:
		mov cl, 01h 			; setear registro flag de que hubo una burbuja
		
		push ax
		push bx

		mov ax, [repIndiceT+si]
		mov bx, [repIndiceT+si+2]

		mov [repIndiceT+si], bx
		mov [repIndiceT+si+2], ax

		pop bx
		pop ax	

		mov [repTiempo+si], bx 	; intercambiar valores entre el mayor y menor
		mov [repTiempo+si+2], ax 	; intercambiar valores entre el mayor y menor

	Actualizar_Burbuja2:
		inc si 						; incrementar indice
		inc si
		inc di
		jmp Algoritmo_Burbuja2 		; repetir ciclo

	Reset_Burbuja2:
		mov di, 00h
		mov si, 00h 			; reset del indice
		cmp cl, 00h 			; no se modifico el registro flag?
		jne Inicio_Burbuja2  		; si se modifico repetir el algoritmo

		ret 				; return

;======================================================================
	; funcion Top_Puntos
	; funcion que hace un top 10 de puntos

Top_Puntos:
	mov si, 00h						; inicializacion de contador (indice del arreglo Input)
	mov di, 00h
	Inicio_Burbuja:
		mov cl, 00h 			; inicializacion de registro flag, para utilizarlo como salida

	Algoritmo_Burbuja: 	
		cmp di, [repCantidad] 		; es el indice igual a la cantidad de numeros?
		jae Reset_Burbuja			; si es igual terminar y saltar

		mov ax, [repPuntos+si] 		; obtener el numero de la izquierda
		mov bx, [repPuntos+si+2] 	; obtener el numero de la derecha

		cmp bx, ax 			; es el numero de la derecha igual al de la izquierda?
		ja Ordenar_Burbuja 		; si es mayor hacer burbuja
		jbe Actualizar_Burbuja 		; si es menor o igual saltar
		
	Ordenar_Burbuja:
		mov cl, 01h 			; setear registro flag de que hubo una burbuja
		
		push ax
		push bx

		mov ax, [repIndiceP+si]
		mov bx, [repIndiceP+si+2]

		mov [repIndiceP+si], bx
		mov [repIndiceP+si+2], ax

		pop bx
		pop ax

		mov [repPuntos+si], bx 	; intercambiar valores entre el mayor y menor
		mov [repPuntos+si+2], ax 	; intercambiar valores entre el mayor y menor

	Actualizar_Burbuja:
		inc si 						; incrementar indice
		inc si
		inc di
		jmp Algoritmo_Burbuja 		; repetir ciclo

	Reset_Burbuja:
		mov di, 00h
		mov si, 00h 			; reset del indice
		cmp cl, 00h 			; no se modifico el registro flag?
		jne Inicio_Burbuja  		; si se modifico repetir el algoritmo

		ret 				; return

;======================================================================
	; funcion Reporte_Tiempo
	; muestra el top 10 tiempos y crea un archivo de reporte

Reporte_Tiempos:
	call Archivo_Top_Tiempos
	
	write_reporte_ln Fnombre4, LDelm, Delm 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc1, Enc1 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc2, Enc2 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc3, Enc3 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc4, Enc4 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc5, Enc5 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc6, Enc6 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc7, Enc7 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LEnc8, Enc8 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre4, LDelm, Delm
	write_reporte_ln Fnombre4, LItem112, Item112
	write_reporte_ln Fnombre4, LDelm, Delm
	mov byte[charbuffer], '1'
	write_reporte Fnombre4, 1, charbuffer
	mov byte[charbuffer], '.'
	write_reporte Fnombre4, 1, charbuffer
	mov byte[charbuffer], 9
	write_reporte Fnombre4, 1, charbuffer
	
	call NewLine
	mov dx, Delm		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln
	mov dx, Item112		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	call Top_Tiempos

	mov dl, '1'
	call WriteCh
	mov dl, '.'
	call WriteCh
	mov dl, 9
	call WriteCh
	
	mov si, 00h
	mov dh, 01h

	Tiempo_Recorrido:
		

		xor eax, eax
		mov ax, [repIndiceT+si]

		cmp ax, '$'
		je Fin_Reporte_Tiempo
				
		mov di, 00h				; inicializacion de contador
		mov cl, 00h
		mov ch, 00h

		Stat_CaracterT:
			xor eax, eax
			mov ax, [repIndiceT+si]

			cmp ch, al
			ja End_Loop_IndiceT

			push ax

			mov ah, 00h
			mov al, [reporte+di]	; capturar el caracter segun el indice

			cmp al, ';'			; el caracter es "\n" ?
			je Do_StatsT

			cmp al, ','			; el caracter es "," ?
			je Do_NextT
			jne Check_UserT
			
			jmp End_CheckT

		Do_NextT:
			inc cl

			jmp End_CheckT

		Check_UserT:
			cmp cl, 0
			ja Check_StatsT

			pop bx
			cmp bl, ch
			jne End_CheckT
			mov dl, al
			call WriteCh

			mov byte[charbuffer], al
			write_reporte Fnombre4, 1, charbuffer

			jmp End_CheckT

		Check_StatsT:
			cmp cl, 1
			jb End_CheckT
			ja Stat_ScoreT

			pop bx
			cmp bl, ch
			jne End_CheckT
			mov dl, 9
			call WriteCh
			call WriteCh
			mov dl, al
			call WriteCh

			mov byte[charbuffer], 9
			write_reporte Fnombre4, 1, charbuffer
			write_reporte Fnombre4, 1, charbuffer
			mov byte[charbuffer], al
			write_reporte Fnombre4, 1, charbuffer

			jmp End_CheckT

		Stat_ScoreT:
			cmp cl, 2
			jne Stat_TimeT

			inc di						; decrementar indice
			mov al, [reporte+di]			; capturar el dato antes del numero

			cmp al, ','					; el caracter es "," ?
			je Es_Hexa1T
			jne Es_Hexa2T				; si no es "," saltar (tiene 2 digitos)

			Es_Hexa1T:
				dec di
				mov al, [reporte+di] 	; capturar el primer digito
				sub al, '0' 			; pasarlo al ascci numerico

				jmp Add_HexaT			; saltar para agregar

			Es_Hexa2T:
				dec di
				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

			Add_HexaT:
				

				jmp End_CheckT

		Stat_TimeT:
			mov al, [reporte+di]			; capturar el dato
			sub al, '0'

			mov bl, 60
			mul bl

			inc di
			inc di
			inc di

			mov bh, [reporte+di]
			cmp bh, ';'					; el caracter es ";" ?
			je Es_Time1T
			jne Es_Time2T				; si no es ";" saltar (tiene 2 digitos)

			Es_Time1T:
				dec di
				mov bh, 0
				mov bl, [reporte+di] 	; capturar el primer digito
				sub bl, '0' 			; pasarlo al ascci numerico

				add ax, bx

				jmp Add_TimeT 			; saltar para agregar

			Es_Time2T:
				dec di
					
				push ax

				mov ah, 0

				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

				pop bx

				add ax, bx

			Add_TimeT:
				pop bx
				cmp bl, ch
				jne End_CheckT
				mov dl, 9
				call WriteCh
				call WriteCh

				mov byte[charbuffer], 9
				write_reporte Fnombre4, 1, charbuffer
				write_reporte Fnombre4, 1, charbuffer

				call Start_Decs5
				mov dl, 's'
				call WriteCh

				mov byte[charbuffer], dl
				write_reporte Fnombre4, 1, charbuffer
				
		End_CheckT:
			inc di

			jmp Stat_CaracterT

		Do_StatsT:

			mov cl, 00h
			inc ch
			inc di
			inc di
			inc di

			jmp Stat_CaracterT

		End_Loop_IndiceT:

			inc dh
			
			cmp dh, 10
			ja Fin_Reporte_Tiempo

			write_reporte Fnombre4, LCRLF, CRLF

			call NewLine
			
			xor ax, ax
			mov al, dh

			call Start_Decs5

			mov byte[charbuffer], '.'
			write_reporte Fnombre4, 1, charbuffer
			mov byte[charbuffer], 9
			write_reporte Fnombre4, 1, charbuffer

			mov dl, '.'
			call WriteCh

			mov dl, 9
			call WriteCh

			inc si
			inc si

			jmp Tiempo_Recorrido

	Fin_Reporte_Tiempo:
		write_reporte Fnombre4, LCRLF, CRLF
		write_reporte_ln Fnombre4, LDelm, Delm


	jmp Administrador

;======================================================================
	; funcion Reporte_Puntos
	; muestra el top 10 puntos y crea un archivo de reporte

Reporte_Puntos:
	call Archivo_Top_Puntos
	
	write_reporte_ln Fnombre3, LDelm, Delm 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc1, Enc1 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc2, Enc2 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc3, Enc3 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc4, Enc4 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc5, Enc5 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc6, Enc6 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc7, Enc7 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LEnc8, Enc8 	; llamada a macro para escribir en el archivo
	write_reporte_ln Fnombre3, LDelm, Delm
	write_reporte_ln Fnombre3, LItem111, Item111
	write_reporte_ln Fnombre3, LDelm, Delm
	mov byte[charbuffer], '1'
	write_reporte Fnombre3, 1, charbuffer
	mov byte[charbuffer], '.'
	write_reporte Fnombre3, 1, charbuffer
	mov byte[charbuffer], 9
	write_reporte Fnombre3, 1, charbuffer

	call NewLine
	mov dx, Delm		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln
	mov dx, Item111		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	call Top_Puntos

	mov dl, '1'
	call WriteCh
	mov dl, '.'
	call WriteCh
	mov dl, 9
	call WriteCh

	mov si, 00h
	mov dh, 01h

	Puntos_Recorrido:		
		xor eax, eax
		mov ax, [repIndiceP+si]
	
		mov di, 00h				; inicializacion de contador
		mov cl, 00h
		mov ch, 00h

		Stat_CaracterP:
			xor eax, eax
			mov ax, [repIndiceP+si]

			cmp ch, al
			ja End_Loop_IndiceP

			push ax

			mov ah, 00h
			mov al, [reporte+di]	; capturar el caracter segun el indice

			cmp al, ';'			; el caracter es "\n" ?
			je Do_StatsP

			cmp al, ','			; el caracter es "," ?
			je Do_NextP
			jne Check_UserP
			
			jmp End_CheckP

		Do_NextP:
			inc cl

			jmp End_CheckP

		Check_UserP:
			cmp cl, 0
			ja Check_StatsP

			pop bx
			cmp bl, ch
			jne End_CheckP
			mov dl, al
			call WriteCh

			mov byte[charbuffer], al
			write_reporte Fnombre3, 1, charbuffer

			jmp End_CheckP

		Check_StatsP:
			cmp cl, 1
			jb End_CheckP
			ja Stat_ScoreP

			pop bx
			cmp bl, ch
			jne End_CheckP
			mov dl, 9
			call WriteCh
			call WriteCh
			mov dl, al
			call WriteCh

			mov byte[charbuffer], 9
			write_reporte Fnombre3, 1, charbuffer
			write_reporte Fnombre3, 1, charbuffer

			mov byte[charbuffer], al
			write_reporte Fnombre3, 1, charbuffer

			jmp End_CheckP

		Stat_ScoreP:
			cmp cl, 2
			jne Stat_TimeP

			inc di						; decrementar indice
			mov al, [reporte+di]			; capturar el dato antes del numero

			cmp al, ','					; el caracter es "," ?
			je Es_Hexa1P
			jne Es_Hexa2P				; si no es "," saltar (tiene 2 digitos)

			Es_Hexa1P:
				dec di
				mov al, [reporte+di] 	; capturar el primer digito
				sub al, '0' 			; pasarlo al ascci numerico

				jmp Add_HexaP			; saltar para agregar

			Es_Hexa2P:
				dec di
				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

			Add_HexaP:
				pop bx
				cmp bl, ch
				jne End_CheckP
				mov dl, 9
				call WriteCh
				call WriteCh

				mov byte[charbuffer], 9
				write_reporte Fnombre3, 1, charbuffer
				write_reporte Fnombre3, 1, charbuffer

				call Start_Decs4

				jmp End_CheckP

		Stat_TimeP:
			mov al, [reporte+di]			; capturar el dato
			sub al, '0'

			mov bl, 60
			mul bl

			inc di
			inc di
			inc di

			mov bh, [reporte+di]
			cmp bh, ';'					; el caracter es ";" ?
			je Es_Time1P
			jne Es_Time2P				; si no es ";" saltar (tiene 2 digitos)

			Es_Time1P:
				dec di
				mov bh, 0
				mov bl, [reporte+di] 	; capturar el primer digito
				sub bl, '0' 			; pasarlo al ascci numerico

				add ax, bx

				jmp Add_TimeP 			; saltar para agregar

			Es_Time2P:
				dec di
					
				push ax

				mov ah, 0

				mov al, [reporte+di] 	; capturar el segundo digito
				sub al, '0' 			; pasarlo a asci numerico

				mov bl, 10 				; asignar 10 al registro
				mul bl 					; multiplicar por 10

				inc di 					; incrementar indice

				mov dl, [reporte+di] 	; capturar el primer digito

				sub dl, '0' 			; pasarlo a asci numerico

				add al, dl 				; sumar los numeros y obtener resultado en hexadecimal

				pop bx

				add ax, bx

			Add_TimeP:
				
		End_CheckP:
			inc di

			jmp Stat_CaracterP

		Do_StatsP:

			mov cl, 00h
			inc ch
			inc di
			inc di
			inc di

			jmp Stat_CaracterP

		End_Loop_IndiceP:
			
			inc dh

			cmp dh, 10
			ja Fin_Reporte_Puntos

			call NewLine

			mov byte[charbuffer], al
			write_reporte Fnombre3, LCRLF, CRLF
			
			xor ax, ax
			mov al, dh

			call Start_Decs4

			mov byte[charbuffer], '.'
			write_reporte Fnombre3, 1, charbuffer
			mov byte[charbuffer], 9
			write_reporte Fnombre3, 1, charbuffer

			mov dl, '.'
			call WriteCh

			mov dl, 9
			call WriteCh

			
			inc si
			inc si

			jmp Puntos_Recorrido

	Fin_Reporte_Puntos:
		write_reporte Fnombre3, LCRLF, CRLF
		write_reporte_ln Fnombre3, LDelm, Delm

		jmp Administrador

;======================================================================
	; funcion administrador
	; interfaz activada cuando ingresa un administrador

Administrador:
	call GetStats
	call NewLine

	call Admin_Menu				; imprimir menu administrador
	call GetCh					; leer caracter de seleccion 

	cmp al, '1'					; es 1?
	je Reporte_Puntos			; top 10 puntos

	cmp al, '2'					; es 2?
	je Reporte_Tiempos			; top 10 tiempo

	cmp al, '3' 				; es 3?
	je Fin_Administrador		; regresar

	jmp Administrador

	Fin_Administrador:
		call NewLine
		jmp Inicio

;======================================================================
	; funcion Admin_Menu
	; imprime las cadenas que forman el menu administrador

Admin_Menu:
	call NewLine

	mov dx, Delm		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Item11 		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln
	
	mov dx, Item12		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Item3		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	call NewLine		; imprime un fin de linea mediante la funcion NewLine

	mov dx, Opc 		; prepara el parametro de la cadena en DX
	call Write 			; imprime la cadena mediante la funcion Write

	ret					; return

;======================================================================
	; funcion Insert_Administrador
	; agrega el usuario y contraseña del administrador

Insert_Administrador:
	mov dx, Fnombre1 			; prepara la ruta del archivo
	mov ah, 3dh 				; funcion 3d, abrir un archivo
	mov al, 01h 				; acceso en modo escritura
	int 21h						; interrupcion DOS
	jc Error_Insert_Administrador
	jnc End_Insert_Administrador

	Error_Insert_Administrador:
		call Crear_Archivo_Datos

		mov al, 'a'
		mov [userInfo+0],al

		mov al, 'd'
		mov [userInfo+1],al

		mov al, 'm'
		mov [userInfo+2],al

		mov al, 'i'
		mov [userInfo+3],al

		mov al, 'n'
		mov [userInfo+4],al

		mov al, ','
		mov [userInfo+5],al

		mov al, '1'
		mov [userInfo+6],al

		mov al, '2'
		mov [userInfo+7],al

		mov al, '3'
		mov [userInfo+8],al

		mov al, '4'
		mov [userInfo+9],al

		mov al, ';'
		mov [userInfo+10],al

		mov al, 0ah
		mov [userInfo+11],al

		mov al, ":"
		mov [userInfo+12],al

		call Escribir_UserInfo

		ret

	End_Insert_Administrador:
		ret

;======================================================================|
	; funcion Escribir_UserAdmin
	; escribe los datos del usuario, puntos, tiempo y los agrega a un archivo

Escribir_UserAdmin:
	mov si, 00h 				; inicializacion del indice en 0

	Nombre_Admin:
		mov al, [userInfo+si]	; cargar en el registro el caracter del arreglo
		cmp al, ',' 			; el caracter es ',' ?
		je Fin_Nombre_Admin	; saltar y finalizar
		mov byte[charbuffer], al

		write_archivo 1, charbuffer 

		inc si 		 				; incrementa el indice si
		jmp Nombre_Admin 		 	; repite el ciclo

	Fin_Nombre_Admin:
		mov al, ',' 				; el caracter es ','
		mov byte[charbuffer], al

		write_archivo 1, charbuffer 

	;escribir el nivel 
		mov al, [nivel] 		
		add al, '0'
		mov byte[charbuffer], al

		write_archivo 1, charbuffer 

		mov al, ',' 				; el caracter es ','
		mov byte[charbuffer], al

		write_archivo 1, charbuffer 

	;escribir el puntaje
		xor eax, eax
		mov al, [puntosFinal]

		call Start_Decs3

		mov al, ',' 				; el caracter es ','
		mov byte[charbuffer], al

		write_archivo 1, charbuffer 

	;escribir el tiempo 
		xor eax, eax
		mov al, [fmin]
		dec al
		call Start_Decs3

		mov al, '.' 				; el caracter es '.'
		mov byte[charbuffer], al
		write_archivo 1, charbuffer 

		xor eax, eax
		mov al, [fsec]
		call Start_Decs3

		mov al, ';' 				; el caracter es ';'
		mov byte[charbuffer], al
		write_archivo_ln 1, charbuffer 

		ret

	Error_Escribir_Admin:
		pop edx
		pop ecx
		pop ebx
		pop eax

		call Crear_Archivo_Admin

		jmp Escribir_UserAdmin

;======================================================================|
	; funcion Escribir_UserInfo
	; escribe los datos del usuario y los agrega a un archivo

Escribir_UserInfo:
	mov si, 00h 				; inicializacion del indice en 1 (para no mostrar la primera ",")

	mov dx, Fnombre1 			; prepara la ruta del archivo
	mov ah, 3dh 				; funcion 3d, abrir un archivo
	mov al, 01h 				; acceso en modo escritura
	int 21h						; interrupcion DOS
	jc Error_Escribir_UserInfo

	mov bx, ax 					; se guarda el puntero del archivo retornado de la funcion

    mov ah, 42h  				; "lseek"
    mov al, 2    				; position relative to end of file
    mov cx, 0   				; offset MSW
    mov dx, 0   				; offset LSW
    int 21h
    jc Error_Escribir_UserInfo

	Escribir_Info:

		mov al, [userInfo+si]	; cargar en el registro el caracter del arreglo

		cmp al, ':' 			; el caracter es ';' ?
		je Fin_Escribir_Info	; saltar y finalizar

		mov byte[charbuffer], al
		
		mov ah, 40h 				; funcion 40, escribir un archivo
		mov cl, 1
		mov dx, charbuffer			; preparacion del texto a escribir
		int 21h 					; interrupcion DOS
		
		jc Error_Escribir_UserInfo

		inc si 		 				; incrementa el indice si
		jmp Escribir_Info 		 	; repite el ciclo


	Fin_Escribir_Info:
		mov ah, 40h 			; funcion 40, escribir un archivo
		mov cl, LCRLF
		mov dx, CRLF			; preparacion del texto a escribir
		int 21h 			; interrupcion DOS
		
		mov ah, 3eh 			; funcion 3e, cerrar un archivo
		int 21h 				; interrupcion DOS

		jc Error_Escribir_UserInfo

		ret

	Error_Escribir_UserInfo:
		call Crear_Archivo_Datos

		jmp Escribir_UserInfo

;======================================================================
	; funcion Crear_Archivo
	; crea un archivo con informacion variada de estadisticas

Crear_Archivo_Admin:
	xor ax, ax

	mov dx, Fnombre2			; prepara la ruta del archivo
	mov ah, 3ch 				; funcion 3c, crear un archivo
	mov cx, 0					; crear un archivo normal
	int 21h						; interrupcion DOS
	jc Error_Creacion2 			; saltar si hay error durante la creacion

	mov bx, ax 					; se guarda el puntero del archivo retornado de la funcion
	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 					; interrupcion DOS
	jc Error_Creacion2
	ret

	Error_Creacion2:
		call NewLine
		call NewLine
		mov dx, FWerror
		call Writeln

		ret

;======================================================================
	; funcion Crear_Archivo
	; crea un archivo con informacion variada de los usuarios

Crear_Archivo_Datos:
	xor ax, ax

	mov dx, Fnombre1			; prepara la ruta del archivo
	mov ah, 3ch 				; funcion 3c, crear un archivo
	mov cx, 0					; crear un archivo normal
	int 21h						; interrupcion DOS
	jc Error_Creacion 			; saltar si hay error durante la creacion

	mov bx, ax 					; se guarda el puntero del archivo retornado de la funcion
	mov ah, 3eh 				; funcion 3e, cerrar un archivo
	int 21h 					; interrupcion DOS
	jc Error_Creacion

	ret

	Error_Creacion:
		call NewLine
		call NewLine
		mov dx, FWerror
		call Writeln

		ret

;======================================================================
	; funcion Leer_Password
	; Solicita el password del usuario y lo guarda en memoria

Leer_Password:
	call NewLine

	mov dx, Pass			; prepara el parametro de la cadena en DX
	call Write				; imprime la cadena mediante la funcion Writeln

	mov di, 00h 			; inicializacion de indice

	Leer_Pass:
		call GetCh2				; capturar caracter mediante la funcion GetCh

		cmp al,0dh 				; el caracter ingresado es Enter?
		je Pass_Leido 			; si es Enter, salir de la lectura

		cmp al, '0' 			; el caracter es 0 ?
		jb Leer_Pass

		cmp al, '9' 			; el caracter es 9 ?
		ja Leer_Pass

		mov dl, '*' 			; preparar parametro
		call WriteCh 			; llamada funcion imprimir caracter

		mov [userInfo+si], al 	; agregar el ultimo caracter ingresado al final del path

		inc si 					; incrementar indice
		inc di 					; incrementar indice auxiliar

		jmp Leer_Pass 			; repetir ciclo de lectura

	Pass_Leido:
		cmp di,0
		je Leer_Pass

		mov byte[userInfo+si], ';' 		; agregar el penultimo caracter

		inc si

		mov byte[userInfo+si], ':' 		; agregar el ultimo caracter 

		mov word[LuserInfo], si

		ret

;======================================================================
	; funcion Leer_Usuario
	; Solicita el nombre del usuario y lo guarda en memoria

Leer_Usuario:
	call NewLine
	call NewLine

	mov dx, User				; prepara el parametro de la cadena en DX
	call Write					; imprime la cadena mediante la funcion Writeln

	mov si, 00h 				; inicializacion de indice

	Leer_User:
		call GetCh2				; capturar caracter mediante la funcion GetCh

		cmp al,0dh 				; el caracter ingresado es Enter?
		je User_Leido 			; si es Enter, salir de la lectura

		cmp al, '0' 			; el caracter es 0 ?
		jb Leer_User

		cmp al, '9' 			; el caracter es 9 ?
		jbe Val_Check

		cmp al, 'A' 			; el caracter es A ?
		jb Leer_User

		cmp al, 'Z' 			; el caracter es Z ?
		jbe Val_Check

		cmp al, '_' 			; el caracter es _ ?
		je Val_Check

		cmp al, 'a' 			; el caracter es a ?
		jb Leer_User

		cmp al, 'z' 			; el caracter es z ?
		jbe Val_Check

		jmp Leer_User

	Val_Check:
		mov dl, al 	 			; preparar parametro
		call WriteCh 			; llamada funcion imprimir caracter

		mov [userInfo+si], al 	; agregar el ultimo caracter ingresado al final del path

		inc si 					; incrementar contador

		jmp Leer_User 			; repetir ciclo de lectura

	User_Leido:
		cmp si, 0
		je Leer_User

		mov byte[userInfo+si], ',' 		; agregar el ultimo caracter ingresado al final del path
		inc si

		ret

;======================================================================
	; funcion Menu
	; imprime las cadenas que forman el menu

Menu:
	mov dx, Delm		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Item1 		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln
	
	mov dx, Item2		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Item3		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	call NewLine		; imprime un fin de linea mediante la funcion NewLine

	mov dx, Opc 		; prepara el parametro de la cadena en DX
	call Write 			; imprime la cadena mediante la funcion Write

	ret					; return

;======================================================================
	; funcion Encabezado
	; imprime las cadenas que forman el encabezado

Encabezado:
	call NewLine		; imprime un fin de linea mediante la funcion NewLine		

	mov dx, Delm		; prepara el parametro de fin de linea en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc1		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln
	
	mov dx, Enc2		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc3		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc4		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc5		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc6		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc7		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	mov dx, Enc8		; prepara el parametro de la cadena en DX
	call Writeln		; imprime la cadena mediante la funcion Writeln

	ret			; return 

;======================================================================
    ; funcion ClearIn
    ; Borrar Buffer del Teclado
    
ClearIn:
    ClearInL1:
        call HasKey        ;    
        jz ClearInL2        ;    
        call GetCh3
        jmp ClearInL1        ;    
    
    ClearInL2:        ;
        ret            

;======================================================================
    ; funcion HasKey
    ; hay una tecla presionada en espera?
    ; zf = 0 => Hay tecla esperando 
    ; zf = 1 => No hay tecla en espera 

HasKey:
    push ax            

    mov ah, 0x01        ; funcion 1
    int 0x16        ; interrupcion bios

    pop ax            

    ret      

;======================================================================
    ; funcion GetCh
    ; ascii tecla presionada
    ; Salida en al codigo ascii sin eco, via BIOS

GetCh3:
    xor ah,ah        ;
    int 0x16        ;    
    ret            ;

;======================================================================
	; funcion GetCh2
	; ascii tecla presionada

GetCh2:
	mov ah,08h			; funcion 8, capturar caracter
	int 21h				; interrupcion DOS
	ret					; return

;======================================================================
	; funcion GetCh
	; ascii tecla presionada y salida en al codigo ascii

GetCh:
	mov ah,01h			; funcion 1, capturar caracter y mostrarlo
	int 21h				; interrupcion DOS
	ret					; return

;======================================================================
	; funcion Writeln
	; imprimir cadena + enter
	;
	; Parametro dx direccion de la cadena	

Writeln:
	call Write      	; imprime la cadena mediante la funcion Write
	mov dx,CRLF     	; prepara el parametro de fin de linea en DX
	call Write      	; imprime la cadena mediante la funcion Write
	ret             	; return

;======================================================================
	; funcion NewLine
	; imprimir un fin de linea en pantalla (\r + \n)

NewLine:
	push dx
	mov dx, CRLF		; prepara el parametro de fin de linea en DX
	call Write			; imprime la cadena mediante la funcion Write
	pop dx
	ret					; return 

;======================================================================
	; funcion Write
	; imprime una cadena terminada en $ en pantalla
	;
	; Parametro dx direccion de la cadena	
	
Write:
	push ax			; preservar ax 
	mov ah, 09h     ; funcion 9, imprimir en pantalla
	int 21h         ; interrupcion DOS
	pop ax			; restaurar ax
	ret             ; return

;======================================================================
	; funcion WriteCh
	; imprimir un caracter ASCII en pantalla
	;
	; Parametro dl direccion del caracter	

WriteCh:
	push ax 		; preservar ax
	mov ah, 02h 	; funcion 2, imprimir caracter en pantalla
	int 21h	 		; interrupcion DOS
	pop ax 			; restaurar ax
	ret 			; return

;======================================================================|
;							D 	A 	T 	A 						       |
;======================================================================|	

SEGMENT data 	
	;MENSAJES ENCABEZADO
	Enc1 db "Universidad de San Carlos de Guatemala $"
	LEnc1 equ $ - Enc1 - 1
	Enc2 db "Facultad de Ingenieria $"
	LEnc2 equ $ - Enc2 - 1
	Enc3 db "Arquitectura de Computadores y Ensambladores 1 $"
	LEnc3 equ $ - Enc3 - 1
	Enc4 db "Primer Semestre 2016 $"
	LEnc4 equ $ - Enc4 - 1
	Enc5 db "Seccion A $"
	LEnc5 equ $ - Enc5 - 1
	Enc6 db "Tercera Practica $"
	LEnc6 equ $ - Enc6 - 1
	Enc7 db 9,"William Fernando Valladares Munoz $"
	LEnc7 equ $ - Enc7 - 1
	Enc8 db 9,9,"    201314510 $"
	LEnc8 equ $ - Enc8 - 1

	;MENSAJES MENU
	Item1 db "1. Ingresar $"
	Item2 db "2. Registrar $"
	Item3 db "3. Salir $"
	Item11 db "1. Top 10 Puntos $"
	Item12 db "2. Top 10 Tiempo $"

	;MENSAJES USUARIOS
	Msg1 db 9, "Inicio de sesion exitoso. $"
	Msg2 db 9, "Inicio de sesion fallido. Verificar datos ingresados. $"
	Msg3 db 9, "Usuario registrado exitosamente. $"
	Msg4 db 9, "Atencion! Usuario registrado anteriormente. $"
	Msg5 db 9, "Modo administrador iniciado. $"

	;MENSAJES VARIOS	
	User db "Ingrese el usuario: $"
	Pass db "Ingrese el password: $"
	Opc db "Elija una opcion: $"
	Delm db "------------------------------------------------- $"
	LDelm equ $ - Delm - 1
	CRLF db 0DH,0AH,'$'
	LCRLF equ $ - CRLF - 1
	clear db " $"
	OpInicio db 9,"$"
	MsgAny db "Presione cualquier tecla para continuar... $"
	MsgWin db "Ganaste! Felicidades y gracias por juegar Snake 1.0 $"

	;MANEJO DE ARCHIVOS
	handle dw 0
	buff times 255 dw '$'
	tempbuff times 255 dw '$'
	charbuffer dw 0
	Fnombre1 db "PRAC3.DAT",00h
	Fnombre2 db "PRAC3.RES",00h
	Fnombre3 db "SCORES.REP",00h
	Fnombre4 db "TIMES.REP",00h
	Ferror db 9,"Error en la lectura del archivo. $"
	FWerror db 9,"Error en la creacion del archivo. $"

	;MANEJO DE USUARIOS
	userInfo times 256 db '$'
	LuserInfo dw 0

	;MANEJO DE ESTADISTICAS
	userStats times 256 db '$'
	LuserStats dw 0

	;HORA DEL SISTEMA
	flagT1 db 0
	flagT2 db 0
	sec db 0
	fsec db 0
	fmin db 0
	fhour db 0

	;MANEJO DE REPORTES
	repCantidad dw 0
	reporte times 1000 db '$'
	repIndiceP times 1000 dw '$'
	repIndiceT times 1000 dw '$'
	repNivel times 1000 dw '$'
	repPuntos times 1000 dw '$'
	repTiempo times 1000 dw '$'
	Item111 db 9,9,"   Top 10 Puntos $"
	LItem111 equ $ - Item111 - 1
	Item112 db 9,9,"   Top 10 Tiempo $"
	LItem112 equ $ - Item112 - 1

	;MANEJO DE MEMORIA DE VIDEO
	sX times 1000 dw 0
	sY times 1000 dw 0
	headX dw 0
	headY dw 0
	posIndex db 0
	posFX dw 90, 100, 170, 90, 100, 40, 80, 120, 30, 170, 120 
	posFY dw 260, 100, 40, 290, 50, 90, 170, 60, 280, 200, 90
	auxFrut db 0
	fruitX dw 0
	fruitY dw 0
  	startaddr dw 0a000h	;start of video memory
    direccion db 0
    puntos db 2
    puntosAux db 0
    puntosFinal db 0
    retardo dw 0ffffh
    nivel db 1

    ;SERPIENTE
    ;colision
    colision DB 0, 0, 0, 0, 0
    ;fruta
	fruta1 DB 00, 10, 10, 10, 00
	fruta2 DB 10, 10, 10, 10, 10
	fruta3 DB 10, 10, 10, 10, 10
	fruta4 DB 10, 10, 10, 10, 10
	fruta5 DB 00, 10, 10, 10, 00
	;cola
	cola1 DB 0, 0, 0, 0, 0
	cola2 DB 0, 0, 0, 0, 0
	cola3 DB 0, 0, 0, 0, 0
	cola4 DB 0, 0, 0, 0, 0
	cola5 DB 0, 0, 0, 0, 0
	;cuerpo
	cuerpo1 DB  00, 48, 48, 48, 00
	cuerpo2 DB  48, 48, 48, 48, 48
	cuerpo3 DB  48, 48, 48, 48, 48
	cuerpo4 DB  48, 48, 48, 48, 48
	cuerpo5 DB  00, 48, 48, 48, 00
	;head
	cabeza1 DB  00, 48, 48, 48, 00
	cabeza2 DB  48, 48, 48, 48, 48
	cabeza3 DB  48, 48, 48, 48, 48
	cabeza4 DB  48, 48, 48, 48, 48
	cabeza5 DB  00, 48, 48, 48, 00

;======================================================================