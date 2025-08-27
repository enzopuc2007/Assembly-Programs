TITLE caractere
.MODEL SMALL
.DATA
    FINALZ DB 10,13,10,13,"Digite ESC para finalizar$"
    VER DB 1Bh
    MSG1 DB 10,13,"Digite um caractere: $"
    MSG2 DB 10,13,"O caractere digitado e um numero.$"
    MSG3 DB 10,13,"O caractere digitado e uma letra.$"
    MSG4 DB 10,13,"Fim do programa$"
    MSG5 DB 10,13,"Caractere estranho$"
.CODE
    MAIN PROC 
        ; Permissão de acesso ao que foi nomeado no .DATA
        MOV AX,@DATA
        MOV DS,AX

    START:
        ; Exibe a mensagem de finalização
        MOV AH,9
        MOV DX,OFFSET FINALZ
        INT 21h

        ; Exibe a mensagem MSG1
        MOV AH,9
        MOV DX,OFFSET MSG1
        INT 21h

        ; Capta um caractere digitado pelo usuário
        MOV AH,1
        INT 21h

        ; Compara os dado do registrador com o digito que finaliza o programa 
        CMP AL,VER 

        ; Condição de final do programa 
        JZ FIM

        ; Compara o dado do registrador BL
        CMP AL,30h
        
        ; Condição de ser numero
        JB TESTE1

        CMP AL,39h

        JA TESTE1
        
        MOV AH,9
        MOV DX,OFFSET MSG2
        INT 21h
        JMP START
        
    TESTE1: 
        CMP AL,41h

        JB TESTE2

        CMP AL,5Ah

        JA TESTE2

        MOV AH,9
        MOV DX,OFFSET MSG3
        INT 21h
        JMP START 

    TESTE2: 
        CMP AL,61h

        JB DESC

        CMP AL,7Ah

        JA DESC

        MOV AH,9
        MOV DX,OFFSET MSG3
        INT 21h
        JMP START

    DESC:
        MOV AH,9
        MOV DX,OFFSET MSG5
        INT 21h
        JMP START

    FIM: 
    MOV AH,4Ch
    INT 21h
 MAIN ENDP
END MAIN




