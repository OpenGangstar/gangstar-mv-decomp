/* _ZN4Data23ObjectDisableCollisionsD1Ev
 * Data::ObjectDisableCollisions::~ObjectDisableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45931
 * Address: 0x002f09ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectDisableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45931
 * Status: analysis listing
 */

002f09ec <_ZN4Data23ObjectDisableCollisionsD1Ev>:
  2f09ec:	b510      	push	{r4, lr}
  2f09ee:	4b07      	ldr	r3, [pc, #28]	(2f0a0c <_ZN4Data23ObjectDisableCollisionsD1Ev+0x20>)
  2f09f0:	4a07      	ldr	r2, [pc, #28]	(2f0a10 <_ZN4Data23ObjectDisableCollisionsD1Ev+0x24>)
  2f09f2:	1c04      	adds	r4, r0, #0
  2f09f4:	447b      	add	r3, pc
  2f09f6:	589a      	ldr	r2, [r3, r2]
  2f09f8:	3208      	adds	r2, #8
  2f09fa:	6002      	str	r2, [r0, #0]
  2f09fc:	68c0      	ldr	r0, [r0, #12]
  2f09fe:	2800      	cmp	r0, #0
  2f0a00:	d001      	beq.n	2f0a06 <_ZN4Data23ObjectDisableCollisionsD1Ev+0x1a>
  2f0a02:	f790 fd09 	bl	281418 <_ZdaPv>
  2f0a06:	1c20      	adds	r0, r4, #0
  2f0a08:	bd10      	pop	{r4, pc}
  2f0a0a:	46c0      	nop			(mov r8, r8)
  2f0a0c:	00383190 	.word	0x00383190
  2f0a10:	00003270 	.word	0x00003270
