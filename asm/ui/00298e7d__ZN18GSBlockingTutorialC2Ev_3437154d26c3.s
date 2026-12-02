/* _ZN18GSBlockingTutorialC2Ev
 * GSBlockingTutorial::GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46093
 * Address: 0x00298e7d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46093
 * Status: analysis listing
 */

00298e7c <_ZN18GSBlockingTutorialC2Ev>:
  298e7c:	4b04      	ldr	r3, [pc, #16]	(298e90 <_ZN18GSBlockingTutorialC2Ev+0x14>)
  298e7e:	4a05      	ldr	r2, [pc, #20]	(298e94 <_ZN18GSBlockingTutorialC2Ev+0x18>)
  298e80:	447b      	add	r3, pc
  298e82:	589a      	ldr	r2, [r3, r2]
  298e84:	2300      	movs	r3, #0
  298e86:	6043      	str	r3, [r0, #4]
  298e88:	3208      	adds	r2, #8
  298e8a:	6002      	str	r2, [r0, #0]
  298e8c:	4770      	bx	lr
  298e8e:	46c0      	nop			(mov r8, r8)
  298e90:	003dad04 	.word	0x003dad04
  298e94:	00000654 	.word	0x00000654
