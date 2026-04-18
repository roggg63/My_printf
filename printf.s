;nasm -f elf64 -l printf.lst printf.s  ;ld -s -o printf printf.o

default rel
buffer_len equ 512

section .bss
print_string resb buffer_len

section .text
global my_printf

my_printf:
            ;mov rsi, 3802
            ;lea rdx, [rel hello_str]
            ;mov rcx, 'g'
            ;mov r8, 7
            ;mov r9, 13

            push rbp
            mov rbp, rsp
            push rbx
            push r12
            push r13
            push r14
            push r15

            lea r10, [rbp+16] ;for arguments that are in stack

            call save_string_in_buffer

            cmp r15, 0
            jne incorrect_specifier

            mov rax, 1
            mov rdi, 1
            lea rsi, [rel print_string]
            mov rdx, r14 ;r14 - correct len
            syscall
            jmp end

            incorrect_specifier:
            mov rax, 1
            mov rdi, 1
            lea rsi, [rel wrong_specifier]
            mov rdx, 24
            syscall

            end:

            pop r15
            pop r14
            pop r13
            pop r12
            pop rbx
            pop rbp


            ret

            ;mov rax, 0x3C
            ;xor rdi, rdi
            ;syscall


save_string_in_buffer:

            xor rbx, rbx
            xor rax, rax
            xor r12, r12 ;for argument index
            xor r13, r13 ;for argument value
            xor r14, r14
            xor r15, r15 ;correct specifier flag

            continue:
            mov al, [rdi + rbx] ;rdi
            cmp al, 0
            je break_1


            cmp al, '%'
            je specifier

            cmp al, '\'
            je back_slash

            mov [rel print_string + r14], al
            inc rbx
            inc r14
            jmp continue

        back_slash:
            inc rbx
            mov al, [rdi + rbx]
            inc rbx
            cmp al, 'n'
            je is_n

            push rax
            mov al, '\'
            mov [rel print_string + r14], al
            xor rax, rax
            pop rax
            inc r14
            mov [rel print_string + r14], al
            inc r14
            jmp continue

            is_n:
            mov al, 0x0a
            mov [rel print_string + r14], al
            inc r14
            jmp continue

        specifier:
            inc rbx
            mov al, [rdi + rbx]
            cmp al, '%'
            je double_percent

            inc r12
            jmp not_double_percent

            double_percent:
            mov al, '%'
            mov [rel print_string + r14], al
            inc r14
            inc rbx
            jmp continue

            not_double_percent:

            cmp r12, 1
            je first_argument

            cmp r12, 2
            je second_argument

            cmp r12, 3
            je third_argument

            cmp r12, 4
            je fourth_argument

            cmp r12, 5
            je fifth_argument

            cmp r12, 6
            jge more_than_five_arguments

        first_argument:
            mov r13, rsi
            jmp got_arg

        second_argument:
            mov r13, rdx
            jmp got_arg

        third_argument:
            mov r13, rcx
            jmp got_arg

        fourth_argument:
            mov r13, r8
            jmp got_arg

        fifth_argument:
            mov r13, r9
            jmp got_arg

        more_than_five_arguments:
            lea rax, [r10 + 8*(r12 - 6)]
            mov r13d, [rax]
            jmp got_arg

        got_arg:
            mov al, [rdi + rbx]


            cmp al, 'b'
            jl unknown_spec
            cmp al, 'x'
            jg unknown_spec


            movzx rax, al
            lea r11, [rel jump_table]
            jmp [r11 + (rax-'b') * 8] ;jmp [r11 + 8*rax - 784]     jmp[r11 + rax*8]

        spec_b:
            push rsi
            push rdx
            push rcx
            push r8
            push r9
            push r11

            mov rdx, 1
            mov r8, 1
            call spec_with_shr
            inc rbx

            pop r11
            pop r9
            pop r8
            pop rcx
            pop rdx
            pop rsi

            jmp continue

        spec_c:
            mov [rel print_string + r14], r13b

            inc r14
            inc rbx
            jmp continue

        spec_d:
            push rsi
            push rdx ;not to lose information
            push rcx
            push r8
            push r9

            movsxd r13, r13d

            xor rdx, rdx
            xor rcx, rcx
            xor r8, r8
            xor r9, r9

            cmp r13, 0
            jge not_negativ

            neg r13
            mov dl, '-'
            mov [rel print_string + r14], dl
            inc r14

            not_negativ:

            mov rax, r13
            mov rcx, 10

            continue_d:
            xor rdx, rdx
            div rcx
            add dl, '0'
            push rdx
            inc r8
            cmp rax, 0
            jne continue_d

            writing_d:
            pop rdx
            mov [rel print_string + r14 + r9], dl
            inc r9
            cmp r9, r8
            jne writing_d

            add r14, r8
            inc rbx

            pop r9
            pop r8
            pop rcx
            pop rdx
            pop rsi

            jmp continue

        spec_f:

            inc rbx
            jmp continue

        spec_o:
            push rsi
            push rdx
            push rcx
            push r8
            push r9
            push r11

            mov rdx, 7
            mov r8, 3
            call spec_with_shr
            inc rbx

            pop r11
            pop r9
            pop r8
            pop rcx
            pop rdx
            pop rsi

            jmp continue

        spec_s:
            push rsi
            push rdx
            push rcx
            push r8
            push r9

            xor rcx, rcx

            continue_s_spec:
            mov al, [r13+rcx]
            cmp byte al, 0
            je s_spec_done

            mov [rel print_string + r14 + rcx], al
            inc rcx
            jmp continue_s_spec

            s_spec_done:
            add r14, rcx

            inc rbx

            pop r9
            pop r8
            pop rcx
            pop rdx
            pop rsi

            jmp continue

        spec_x:
            push rsi
            push rdx
            push rcx
            push r8
            push r9
            push r11

            mov rdx, 15
            mov r8, 4
            call spec_with_shr
            inc rbx

            pop r11
            pop r9
            pop r8
            pop rcx
            pop rdx
            pop rsi

            jmp continue


        unknown_spec:
            inc r15

            break_1:
            ret

spec_with_shr:
            xor rcx, rcx
            xor r9, r9

            continue_wshr:

            xor r11, r11


            mov r11, r13

            and r11, rdx
            add r11, '0'

            cmp r11, '9'
            jle continue_cycle_wshr

            add r11, 7

            continue_cycle_wshr:

            push r11
            inc r9
            mov cl, r8b
            shr r13, cl
            cmp r13, 0
            jne continue_wshr

            write_wshr:
            pop r11
            mov [rel print_string + r14], r11b
            inc r14
            dec r9
            cmp r9, 0
            jne write_wshr

            ret

jump_table:
            dq spec_b
            dq spec_c
            dq spec_d
            dq unknown_spec
            dq spec_f
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq spec_o
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq spec_s
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq unknown_spec
            dq spec_x




section     .data

wrong_specifier     db "your specifier is wrong", 0x0a, 0
hello_str           db "hello", 0
Msg:                db "number is %x and string is %s \nchar is %c \ntesting \l \o \x \nbinary is %b \noct is %o \ntesting \b \l \p \nvadik popa %%", 0x0a, 0
MsgLen              equ $ - Msg
