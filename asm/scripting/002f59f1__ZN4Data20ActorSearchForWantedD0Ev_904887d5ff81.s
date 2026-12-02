/* _ZN4Data20ActorSearchForWantedD0Ev
 * Data::ActorSearchForWanted::~ActorSearchForWanted()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59209
 * Address: 0x002f59f1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSearchForWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59209
 * Status: analysis listing
 */

002f59f0 <_ZN4Data20ActorSearchForWantedD0Ev>:
  2f59f0:	b510      	push	{r4, lr}
  2f59f2:	4b08      	ldr	r3, [pc, #32]	(2f5a14 <_ZN4Data20ActorSearchForWantedD0Ev+0x24>)
  2f59f4:	4a08      	ldr	r2, [pc, #32]	(2f5a18 <_ZN4Data20ActorSearchForWantedD0Ev+0x28>)
  2f59f6:	1c04      	adds	r4, r0, #0
  2f59f8:	447b      	add	r3, pc
  2f59fa:	589a      	ldr	r2, [r3, r2]
  2f59fc:	3208      	adds	r2, #8
  2f59fe:	6002      	str	r2, [r0, #0]
  2f5a00:	68c0      	ldr	r0, [r0, #12]
  2f5a02:	2800      	cmp	r0, #0
  2f5a04:	d001      	beq.n	2f5a0a <_ZN4Data20ActorSearchForWantedD0Ev+0x1a>
  2f5a06:	f78b fd07 	bl	281418 <_ZdaPv>
  2f5a0a:	1c20      	adds	r0, r4, #0
  2f5a0c:	f78b fd0a 	bl	281424 <_ZdlPv>
  2f5a10:	1c20      	adds	r0, r4, #0
  2f5a12:	bd10      	pop	{r4, pc}
  2f5a14:	0037e18c 	.word	0x0037e18c
  2f5a18:	000010f4 	.word	0x000010f4
