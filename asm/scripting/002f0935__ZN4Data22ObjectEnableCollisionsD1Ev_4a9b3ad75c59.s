/* _ZN4Data22ObjectEnableCollisionsD1Ev
 * Data::ObjectEnableCollisions::~ObjectEnableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49871
 * Address: 0x002f0935  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectEnableCollisions
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49871
 * Status: analysis listing
 */

002f0934 <_ZN4Data22ObjectEnableCollisionsD1Ev>:
  2f0934:	b510      	push	{r4, lr}
  2f0936:	4b07      	ldr	r3, [pc, #28]	(2f0954 <_ZN4Data22ObjectEnableCollisionsD1Ev+0x20>)
  2f0938:	4a07      	ldr	r2, [pc, #28]	(2f0958 <_ZN4Data22ObjectEnableCollisionsD1Ev+0x24>)
  2f093a:	1c04      	adds	r4, r0, #0
  2f093c:	447b      	add	r3, pc
  2f093e:	589a      	ldr	r2, [r3, r2]
  2f0940:	3208      	adds	r2, #8
  2f0942:	6002      	str	r2, [r0, #0]
  2f0944:	68c0      	ldr	r0, [r0, #12]
  2f0946:	2800      	cmp	r0, #0
  2f0948:	d001      	beq.n	2f094e <_ZN4Data22ObjectEnableCollisionsD1Ev+0x1a>
  2f094a:	f790 fd65 	bl	281418 <_ZdaPv>
  2f094e:	1c20      	adds	r0, r4, #0
  2f0950:	bd10      	pop	{r4, pc}
  2f0952:	46c0      	nop			(mov r8, r8)
  2f0954:	00383248 	.word	0x00383248
  2f0958:	000005d8 	.word	0x000005d8
