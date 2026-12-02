/* _ZN18GSInterruptLoading4dtorEPK12StateMachine
 * GSInterruptLoading::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57056
 * Address: 0x0029ac0d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSInterruptLoading
 * Source file candidate: GSInterruptLoading.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57056
 * Status: analysis listing
 */

0029ac0c <_ZN18GSInterruptLoading4dtorEPK12StateMachine>:
  29ac0c:	b510      	push	{r4, lr}
  29ac0e:	4c0c      	ldr	r4, [pc, #48]	(29ac40 <_ZN18GSInterruptLoading4dtorEPK12StateMachine+0x34>)
  29ac10:	4b0c      	ldr	r3, [pc, #48]	(29ac44 <_ZN18GSInterruptLoading4dtorEPK12StateMachine+0x38>)
  29ac12:	22fe      	movs	r2, #254
  29ac14:	447c      	add	r4, pc
  29ac16:	58e3      	ldr	r3, [r4, r3]
  29ac18:	0592      	lsls	r2, r2, #22
  29ac1a:	601a      	str	r2, [r3, #0]
  29ac1c:	f0bb f95e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29ac20:	2201      	movs	r2, #1
  29ac22:	4252      	negs	r2, r2
  29ac24:	2107      	movs	r1, #7
  29ac26:	2300      	movs	r3, #0
  29ac28:	f0ba fb24 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29ac2c:	4b06      	ldr	r3, [pc, #24]	(29ac48 <_ZN18GSInterruptLoading4dtorEPK12StateMachine+0x3c>)
  29ac2e:	58e3      	ldr	r3, [r4, r3]
  29ac30:	6818      	ldr	r0, [r3, #0]
  29ac32:	f0cc fb03 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29ac36:	4b05      	ldr	r3, [pc, #20]	(29ac4c <_ZN18GSInterruptLoading4dtorEPK12StateMachine+0x40>)
  29ac38:	2200      	movs	r2, #0
  29ac3a:	58e3      	ldr	r3, [r4, r3]
  29ac3c:	701a      	strb	r2, [r3, #0]
  29ac3e:	bd10      	pop	{r4, pc}
  29ac40:	003d8f70 	.word	0x003d8f70
  29ac44:	0000174c 	.word	0x0000174c
  29ac48:	00000554 	.word	0x00000554
  29ac4c:	000025e0 	.word	0x000025e0
