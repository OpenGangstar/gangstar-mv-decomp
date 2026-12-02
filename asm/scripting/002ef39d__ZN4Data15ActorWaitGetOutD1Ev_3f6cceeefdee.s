/* _ZN4Data15ActorWaitGetOutD1Ev
 * Data::ActorWaitGetOut::~ActorWaitGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71321
 * Address: 0x002ef39d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71321
 * Status: analysis listing
 */

002ef39c <_ZN4Data15ActorWaitGetOutD1Ev>:
  2ef39c:	b510      	push	{r4, lr}
  2ef39e:	4b07      	ldr	r3, [pc, #28]	(2ef3bc <_ZN4Data15ActorWaitGetOutD1Ev+0x20>)
  2ef3a0:	4a07      	ldr	r2, [pc, #28]	(2ef3c0 <_ZN4Data15ActorWaitGetOutD1Ev+0x24>)
  2ef3a2:	1c04      	adds	r4, r0, #0
  2ef3a4:	447b      	add	r3, pc
  2ef3a6:	589a      	ldr	r2, [r3, r2]
  2ef3a8:	3208      	adds	r2, #8
  2ef3aa:	6002      	str	r2, [r0, #0]
  2ef3ac:	68c0      	ldr	r0, [r0, #12]
  2ef3ae:	2800      	cmp	r0, #0
  2ef3b0:	d001      	beq.n	2ef3b6 <_ZN4Data15ActorWaitGetOutD1Ev+0x1a>
  2ef3b2:	f792 f831 	bl	281418 <_ZdaPv>
  2ef3b6:	1c20      	adds	r0, r4, #0
  2ef3b8:	bd10      	pop	{r4, pc}
  2ef3ba:	46c0      	nop			(mov r8, r8)
  2ef3bc:	003847e0 	.word	0x003847e0
  2ef3c0:	00001ba4 	.word	0x00001ba4
