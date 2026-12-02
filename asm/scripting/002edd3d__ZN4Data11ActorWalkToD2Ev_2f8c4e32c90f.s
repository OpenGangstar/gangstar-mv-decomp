/* _ZN4Data11ActorWalkToD2Ev
 * Data::ActorWalkTo::~ActorWalkTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64929
 * Address: 0x002edd3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalkTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64929
 * Status: analysis listing
 */

002edd3c <_ZN4Data11ActorWalkToD2Ev>:
  2edd3c:	b510      	push	{r4, lr}
  2edd3e:	4b09      	ldr	r3, [pc, #36]	(2edd64 <_ZN4Data11ActorWalkToD2Ev+0x28>)
  2edd40:	4a09      	ldr	r2, [pc, #36]	(2edd68 <_ZN4Data11ActorWalkToD2Ev+0x2c>)
  2edd42:	1c04      	adds	r4, r0, #0
  2edd44:	447b      	add	r3, pc
  2edd46:	589a      	ldr	r2, [r3, r2]
  2edd48:	3208      	adds	r2, #8
  2edd4a:	6002      	str	r2, [r0, #0]
  2edd4c:	68c0      	ldr	r0, [r0, #12]
  2edd4e:	2800      	cmp	r0, #0
  2edd50:	d001      	beq.n	2edd56 <_ZN4Data11ActorWalkToD2Ev+0x1a>
  2edd52:	f793 fb61 	bl	281418 <_ZdaPv>
  2edd56:	6960      	ldr	r0, [r4, #20]
  2edd58:	2800      	cmp	r0, #0
  2edd5a:	d001      	beq.n	2edd60 <_ZN4Data11ActorWalkToD2Ev+0x24>
  2edd5c:	f793 fb5c 	bl	281418 <_ZdaPv>
  2edd60:	1c20      	adds	r0, r4, #0
  2edd62:	bd10      	pop	{r4, pc}
  2edd64:	00385e40 	.word	0x00385e40
  2edd68:	000029dc 	.word	0x000029dc
