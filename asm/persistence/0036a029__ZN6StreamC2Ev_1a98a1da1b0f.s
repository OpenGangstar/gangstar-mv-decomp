/* _ZN6StreamC2Ev
 * Stream::Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72300
 * Address: 0x0036a029  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72300
 * Status: analysis listing
 */

0036a028 <_ZN6StreamC2Ev>:
  36a028:	4b04      	ldr	r3, [pc, #16]	(36a03c <_ZN6StreamC2Ev+0x14>)
  36a02a:	4a05      	ldr	r2, [pc, #20]	(36a040 <_ZN6StreamC2Ev+0x18>)
  36a02c:	447b      	add	r3, pc
  36a02e:	589a      	ldr	r2, [r3, r2]
  36a030:	2300      	movs	r3, #0
  36a032:	7103      	strb	r3, [r0, #4]
  36a034:	3208      	adds	r2, #8
  36a036:	6002      	str	r2, [r0, #0]
  36a038:	4770      	bx	lr
  36a03a:	46c0      	nop			(mov r8, r8)
  36a03c:	00309b58 	.word	0x00309b58
  36a040:	00002348 	.word	0x00002348
