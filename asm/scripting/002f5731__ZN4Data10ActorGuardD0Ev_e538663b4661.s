/* _ZN4Data10ActorGuardD0Ev
 * Data::ActorGuard::~ActorGuard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54800
 * Address: 0x002f5731  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGuard
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54800
 * Status: analysis listing
 */

002f5730 <_ZN4Data10ActorGuardD0Ev>:
  2f5730:	b510      	push	{r4, lr}
  2f5732:	4b08      	ldr	r3, [pc, #32]	(2f5754 <_ZN4Data10ActorGuardD0Ev+0x24>)
  2f5734:	4a08      	ldr	r2, [pc, #32]	(2f5758 <_ZN4Data10ActorGuardD0Ev+0x28>)
  2f5736:	1c04      	adds	r4, r0, #0
  2f5738:	447b      	add	r3, pc
  2f573a:	589a      	ldr	r2, [r3, r2]
  2f573c:	3208      	adds	r2, #8
  2f573e:	6002      	str	r2, [r0, #0]
  2f5740:	68c0      	ldr	r0, [r0, #12]
  2f5742:	2800      	cmp	r0, #0
  2f5744:	d001      	beq.n	2f574a <_ZN4Data10ActorGuardD0Ev+0x1a>
  2f5746:	f78b fe67 	bl	281418 <_ZdaPv>
  2f574a:	1c20      	adds	r0, r4, #0
  2f574c:	f78b fe6a 	bl	281424 <_ZdlPv>
  2f5750:	1c20      	adds	r0, r4, #0
  2f5752:	bd10      	pop	{r4, pc}
  2f5754:	0037e44c 	.word	0x0037e44c
  2f5758:	00003538 	.word	0x00003538
