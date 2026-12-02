/* _ZN6GSFadeD2Ev
 * GSFade::~GSFade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57058
 * Address: 0x00299715  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57058
 * Status: analysis listing
 */

00299714 <_ZN6GSFadeD2Ev>:
  299714:	4b03      	ldr	r3, [pc, #12]	(299724 <_ZN6GSFadeD2Ev+0x10>)
  299716:	4a04      	ldr	r2, [pc, #16]	(299728 <_ZN6GSFadeD2Ev+0x14>)
  299718:	447b      	add	r3, pc
  29971a:	589a      	ldr	r2, [r3, r2]
  29971c:	3208      	adds	r2, #8
  29971e:	6002      	str	r2, [r0, #0]
  299720:	4770      	bx	lr
  299722:	46c0      	nop			(mov r8, r8)
  299724:	003da46c 	.word	0x003da46c
  299728:	00000a94 	.word	0x00000a94
