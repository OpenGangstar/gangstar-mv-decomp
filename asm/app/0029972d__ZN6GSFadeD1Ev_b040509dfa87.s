/* _ZN6GSFadeD1Ev
 * GSFade::~GSFade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61771
 * Address: 0x0029972d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61771
 * Status: analysis listing
 */

0029972c <_ZN6GSFadeD1Ev>:
  29972c:	4b03      	ldr	r3, [pc, #12]	(29973c <_ZN6GSFadeD1Ev+0x10>)
  29972e:	4a04      	ldr	r2, [pc, #16]	(299740 <_ZN6GSFadeD1Ev+0x14>)
  299730:	447b      	add	r3, pc
  299732:	589a      	ldr	r2, [r3, r2]
  299734:	3208      	adds	r2, #8
  299736:	6002      	str	r2, [r0, #0]
  299738:	4770      	bx	lr
  29973a:	46c0      	nop			(mov r8, r8)
  29973c:	003da454 	.word	0x003da454
  299740:	00000a94 	.word	0x00000a94
