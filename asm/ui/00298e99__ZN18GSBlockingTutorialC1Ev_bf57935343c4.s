/* _ZN18GSBlockingTutorialC1Ev
 * GSBlockingTutorial::GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47728
 * Address: 0x00298e99  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47728
 * Status: analysis listing
 */

00298e98 <_ZN18GSBlockingTutorialC1Ev>:
  298e98:	4b04      	ldr	r3, [pc, #16]	(298eac <_ZN18GSBlockingTutorialC1Ev+0x14>)
  298e9a:	4a05      	ldr	r2, [pc, #20]	(298eb0 <_ZN18GSBlockingTutorialC1Ev+0x18>)
  298e9c:	447b      	add	r3, pc
  298e9e:	589a      	ldr	r2, [r3, r2]
  298ea0:	2300      	movs	r3, #0
  298ea2:	6043      	str	r3, [r0, #4]
  298ea4:	3208      	adds	r2, #8
  298ea6:	6002      	str	r2, [r0, #0]
  298ea8:	4770      	bx	lr
  298eaa:	46c0      	nop			(mov r8, r8)
  298eac:	003dace8 	.word	0x003dace8
  298eb0:	00000654 	.word	0x00000654
