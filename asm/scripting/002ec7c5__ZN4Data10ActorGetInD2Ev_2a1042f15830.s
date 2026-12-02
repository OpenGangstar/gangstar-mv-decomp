/* _ZN4Data10ActorGetInD2Ev
 * Data::ActorGetIn::~ActorGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48810
 * Address: 0x002ec7c5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48810
 * Status: analysis listing
 */

002ec7c4 <_ZN4Data10ActorGetInD2Ev>:
  2ec7c4:	b510      	push	{r4, lr}
  2ec7c6:	4b09      	ldr	r3, [pc, #36]	(2ec7ec <_ZN4Data10ActorGetInD2Ev+0x28>)
  2ec7c8:	4a09      	ldr	r2, [pc, #36]	(2ec7f0 <_ZN4Data10ActorGetInD2Ev+0x2c>)
  2ec7ca:	1c04      	adds	r4, r0, #0
  2ec7cc:	447b      	add	r3, pc
  2ec7ce:	589a      	ldr	r2, [r3, r2]
  2ec7d0:	3208      	adds	r2, #8
  2ec7d2:	6002      	str	r2, [r0, #0]
  2ec7d4:	6900      	ldr	r0, [r0, #16]
  2ec7d6:	2800      	cmp	r0, #0
  2ec7d8:	d001      	beq.n	2ec7de <_ZN4Data10ActorGetInD2Ev+0x1a>
  2ec7da:	f794 fe1d 	bl	281418 <_ZdaPv>
  2ec7de:	69a0      	ldr	r0, [r4, #24]
  2ec7e0:	2800      	cmp	r0, #0
  2ec7e2:	d001      	beq.n	2ec7e8 <_ZN4Data10ActorGetInD2Ev+0x24>
  2ec7e4:	f794 fe18 	bl	281418 <_ZdaPv>
  2ec7e8:	1c20      	adds	r0, r4, #0
  2ec7ea:	bd10      	pop	{r4, pc}
  2ec7ec:	003873b8 	.word	0x003873b8
  2ec7f0:	000009c8 	.word	0x000009c8
