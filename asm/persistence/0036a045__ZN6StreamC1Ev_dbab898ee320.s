/* _ZN6StreamC1Ev
 * Stream::Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66705
 * Address: 0x0036a045  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66705
 * Status: analysis listing
 */

0036a044 <_ZN6StreamC1Ev>:
  36a044:	4b04      	ldr	r3, [pc, #16]	(36a058 <_ZN6StreamC1Ev+0x14>)
  36a046:	4a05      	ldr	r2, [pc, #20]	(36a05c <_ZN6StreamC1Ev+0x18>)
  36a048:	447b      	add	r3, pc
  36a04a:	589a      	ldr	r2, [r3, r2]
  36a04c:	2300      	movs	r3, #0
  36a04e:	7103      	strb	r3, [r0, #4]
  36a050:	3208      	adds	r2, #8
  36a052:	6002      	str	r2, [r0, #0]
  36a054:	4770      	bx	lr
  36a056:	46c0      	nop			(mov r8, r8)
  36a058:	00309b3c 	.word	0x00309b3c
  36a05c:	00002348 	.word	0x00002348
