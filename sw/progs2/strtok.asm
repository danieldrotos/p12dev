	.cpu	p2

	.org	1

	mvzl	sp,stack

	mvzl	r0,s0
	call	proc_str
	mvzl	r0,s1
	call	proc_str
	mvzl	r0,s2
	call	proc_str
	mvzl	r0,s3
	call	proc_str
	mvzl	r0,s4
	call	proc_str

	mvzl	r0,buf
	mvzl	r1,50
	call	le_init

main:
	call	le_read
	NC jmp	main
	ces	eprints
	.db	"\n"
	mvzl	r0,buf
	call	proc_str
	mvzl	r0,buf
	ces	estr_eq
	.db	"quit"
	C call	exit
	jmp	main

	
proc_str:
	push	lr
	mvzl	r5,0		; token counter
	mov	r1,r0
	ces	eprintf
	.dp	"Processing: \"%s\"\n"
proc_cyc:	
	mvzl	r1,delim
	call	str_tok
	NC jmp	proc_end
proc_found:
	mov	r1,r5
	mov	r2,r4
	ces	eprintf
	.dp	"Token[%d]: \"%s\"\n"
	mvzl	r0,0
	inc	r5
	jmp	proc_cyc
proc_end:
	pop	pc

delim:	.db	" \t\n\r"
s0:	.db	"a "
s1:	.db	"tok0 tok1 tok2"
s2:	.db	"  ttt   aaa  bb"
s3:	.db	"00   11   2222  "
s4:	.db	"  a0  b1  c2  d3  "

buf:	.ds	50
	
	.ds	100
stack:	.ds	1
	
