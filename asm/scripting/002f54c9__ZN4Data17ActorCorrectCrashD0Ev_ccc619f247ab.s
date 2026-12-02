/* _ZN4Data17ActorCorrectCrashD0Ev
 * Data::ActorCorrectCrash::~ActorCorrectCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46548
 * Address: 0x002f54c9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCorrectCrash
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46548
 * Status: analysis listing
 */

002f54c8 <_ZN4Data17ActorCorrectCrashD0Ev>:
  2f54c8:	b510      	push	{r4, lr}
  2f54ca:	4b08      	ldr	r3, [pc, #32]	(2f54ec <_ZN4Data17ActorCorrectCrashD0Ev+0x24>)
  2f54cc:	4a08      	ldr	r2, [pc, #32]	(2f54f0 <_ZN4Data17ActorCorrectCrashD0Ev+0x28>)
  2f54ce:	1c04      	adds	r4, r0, #0
  2f54d0:	447b      	add	r3, pc
  2f54d2:	589a      	ldr	r2, [r3, r2]
  2f54d4:	3208      	adds	r2, #8
  2f54d6:	6002      	str	r2, [r0, #0]
  2f54d8:	68c0      	ldr	r0, [r0, #12]
  2f54da:	2800      	cmp	r0, #0
  2f54dc:	d001      	beq.n	2f54e2 <_ZN4Data17ActorCorrectCrashD0Ev+0x1a>
  2f54de:	f78b ff9b 	bl	281418 <_ZdaPv>
  2f54e2:	1c20      	adds	r0, r4, #0
  2f54e4:	f78b ff9e 	bl	281424 <_ZdlPv>
  2f54e8:	1c20      	adds	r0, r4, #0
  2f54ea:	bd10      	pop	{r4, pc}
  2f54ec:	0037e6b4 	.word	0x0037e6b4
  2f54f0:	00001770 	.word	0x00001770
