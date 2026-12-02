/* _ZN4Data13ObjectPlaySFXD1Ev
 * Data::ObjectPlaySFX::~ObjectPlaySFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59630
 * Address: 0x002f0c35  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlaySFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59630
 * Status: analysis listing
 */

002f0c34 <_ZN4Data13ObjectPlaySFXD1Ev>:
  2f0c34:	b510      	push	{r4, lr}
  2f0c36:	4b07      	ldr	r3, [pc, #28]	(2f0c54 <_ZN4Data13ObjectPlaySFXD1Ev+0x20>)
  2f0c38:	4a07      	ldr	r2, [pc, #28]	(2f0c58 <_ZN4Data13ObjectPlaySFXD1Ev+0x24>)
  2f0c3a:	1c04      	adds	r4, r0, #0
  2f0c3c:	447b      	add	r3, pc
  2f0c3e:	589a      	ldr	r2, [r3, r2]
  2f0c40:	3208      	adds	r2, #8
  2f0c42:	6002      	str	r2, [r0, #0]
  2f0c44:	6900      	ldr	r0, [r0, #16]
  2f0c46:	2800      	cmp	r0, #0
  2f0c48:	d001      	beq.n	2f0c4e <_ZN4Data13ObjectPlaySFXD1Ev+0x1a>
  2f0c4a:	f790 fbe5 	bl	281418 <_ZdaPv>
  2f0c4e:	1c20      	adds	r0, r4, #0
  2f0c50:	bd10      	pop	{r4, pc}
  2f0c52:	46c0      	nop			(mov r8, r8)
  2f0c54:	00382f48 	.word	0x00382f48
  2f0c58:	00001a8c 	.word	0x00001a8c
