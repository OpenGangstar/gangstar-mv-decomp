/* _ZN4Data13CineExplosionD1Ev
 * Data::CineExplosion::~CineExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54255
 * Address: 0x002efee5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineExplosion
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54255
 * Status: analysis listing
 */

002efee4 <_ZN4Data13CineExplosionD1Ev>:
  2efee4:	b510      	push	{r4, lr}
  2efee6:	4b07      	ldr	r3, [pc, #28]	(2eff04 <_ZN4Data13CineExplosionD1Ev+0x20>)
  2efee8:	4a07      	ldr	r2, [pc, #28]	(2eff08 <_ZN4Data13CineExplosionD1Ev+0x24>)
  2efeea:	1c04      	adds	r4, r0, #0
  2efeec:	447b      	add	r3, pc
  2efeee:	589a      	ldr	r2, [r3, r2]
  2efef0:	3208      	adds	r2, #8
  2efef2:	6002      	str	r2, [r0, #0]
  2efef4:	68c0      	ldr	r0, [r0, #12]
  2efef6:	2800      	cmp	r0, #0
  2efef8:	d001      	beq.n	2efefe <_ZN4Data13CineExplosionD1Ev+0x1a>
  2efefa:	f791 fa8d 	bl	281418 <_ZdaPv>
  2efefe:	1c20      	adds	r0, r4, #0
  2eff00:	bd10      	pop	{r4, pc}
  2eff02:	46c0      	nop			(mov r8, r8)
  2eff04:	00383c98 	.word	0x00383c98
  2eff08:	00001868 	.word	0x00001868
