	.text
	.file	"lineuve"
	.globl	main                            # -- Begin function main
	.p2align	4, 0x90
	.type	main,@function
main:                                   # @main
	.cfi_startproc
# %bb.0:                                # %entry
	pushq	%rbx
	.cfi_def_cfa_offset 16
	.cfi_offset %rbx, -16
	leaq	.Lstr.0(%rip), %rdi
	callq	read_input@PLT
	leaq	.Lstr.1(%rip), %rdi
	movq	%rax, %rsi
	callq	str_concat@PLT
	leaq	.L.fmt_str(%rip), %rbx
	movq	%rbx, %rdi
	movq	%rax, %rsi
	xorl	%eax, %eax
	callq	printf@PLT
	leaq	.Lstr.2(%rip), %rsi
	movq	%rbx, %rdi
	xorl	%eax, %eax
	callq	printf@PLT
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 8
	retq
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	.Lstr.2,@object                 # @str.2
	.section	.rodata.str1.1,"aMS",@progbits,1
.Lstr.2:
	.asciz	"\n"
	.size	.Lstr.2, 2

	.type	.Lstr.0,@object                 # @str.0
.Lstr.0:
	.asciz	"Coloque seu nome: "
	.size	.Lstr.0, 19

	.type	.Lstr.1,@object                 # @str.1
.Lstr.1:
	.asciz	"Hello World: "
	.size	.Lstr.1, 14

	.type	.L.fmt_str,@object              # @.fmt_str
.L.fmt_str:
	.asciz	"%s"
	.size	.L.fmt_str, 3

	.section	".note.GNU-stack","",@progbits
