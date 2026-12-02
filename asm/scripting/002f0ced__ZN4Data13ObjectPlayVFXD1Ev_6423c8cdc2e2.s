/* _ZN4Data13ObjectPlayVFXD1Ev
 * Data::ObjectPlayVFX::~ObjectPlayVFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65006
 * Address: 0x002f0ced  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlayVFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65006
 * Status: analysis listing
 */

002f0cec <_ZN4Data13ObjectPlayVFXD1Ev>:
  2f0cec:	b510      	push	{r4, lr}
  2f0cee:	4b07      	ldr	r3, [pc, #28]	(2f0d0c <_ZN4Data13ObjectPlayVFXD1Ev+0x20>)
  2f0cf0:	4a07      	ldr	r2, [pc, #28]	(2f0d10 <_ZN4Data13ObjectPlayVFXD1Ev+0x24>)
  2f0cf2:	1c04      	adds	r4, r0, #0
  2f0cf4:	447b      	add	r3, pc
  2f0cf6:	589a      	ldr	r2, [r3, r2]
  2f0cf8:	3208      	adds	r2, #8
  2f0cfa:	6002      	str	r2, [r0, #0]
  2f0cfc:	6900      	ldr	r0, [r0, #16]
  2f0cfe:	2800      	cmp	r0, #0
  2f0d00:	d001      	beq.n	2f0d06 <_ZN4Data13ObjectPlayVFXD1Ev+0x1a>
  2f0d02:	f790 fb89 	bl	281418 <_ZdaPv>
  2f0d06:	1c20      	adds	r0, r4, #0
  2f0d08:	bd10      	pop	{r4, pc}
  2f0d0a:	46c0      	nop			(mov r8, r8)
  2f0d0c:	00382e90 	.word	0x00382e90
  2f0d10:	000010e0 	.word	0x000010e0
