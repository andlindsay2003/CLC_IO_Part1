.global _start
_start:
	ldr r0,=0xff200000
loop:
	mov r1,#682 //load the binary number to change which leds turn on
	str r1,[r0]
	bl delay
	mov r1,#0
	str r1,[r0]
	bl delay
	B loop
delay:
	mov r2, #50
outer: mov r3,#0xFF
inner: subs r3,r3,#1
	BNE inner
	
	subs r2,r2,#1
	bne outer
	
	bx lr
// 1 number to load for last led
// 341 number to load for even leds
// 682 numver to load for odd leds