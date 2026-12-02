/* _ZN4Data13CineExplosionD0Ev
 * Data::CineExplosion::~CineExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48850
 * Address: 0x002f5e95  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineExplosion
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48850
 * Status: analysis listing
 */

002f5e94 <_ZN4Data13CineExplosionD0Ev>:
  2f5e94:	b510      	push	{r4, lr}
  2f5e96:	4b08      	ldr	r3, [pc, #32]	(2f5eb8 <_ZN4Data13CineExplosionD0Ev+0x24>)
  2f5e98:	4a08      	ldr	r2, [pc, #32]	(2f5ebc <_ZN4Data13CineExplosionD0Ev+0x28>)
  2f5e9a:	1c04      	adds	r4, r0, #0
  2f5e9c:	447b      	add	r3, pc
  2f5e9e:	589a      	ldr	r2, [r3, r2]
  2f5ea0:	3208      	adds	r2, #8
  2f5ea2:	6002      	str	r2, [r0, #0]
  2f5ea4:	68c0      	ldr	r0, [r0, #12]
  2f5ea6:	2800      	cmp	r0, #0
  2f5ea8:	d001      	beq.n	2f5eae <_ZN4Data13CineExplosionD0Ev+0x1a>
  2f5eaa:	f78b fab5 	bl	281418 <_ZdaPv>
  2f5eae:	1c20      	adds	r0, r4, #0
  2f5eb0:	f78b fab8 	bl	281424 <_ZdlPv>
  2f5eb4:	1c20      	adds	r0, r4, #0
  2f5eb6:	bd10      	pop	{r4, pc}
  2f5eb8:	0037dce8 	.word	0x0037dce8
  2f5ebc:	00001868 	.word	0x00001868
