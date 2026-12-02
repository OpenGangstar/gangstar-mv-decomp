/* _ZN4Data15ActorFollowPathD1Ev
 * Data::ActorFollowPath::~ActorFollowPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62516
 * Address: 0x002ed37d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62516
 * Status: analysis listing
 */

002ed37c <_ZN4Data15ActorFollowPathD1Ev>:
  2ed37c:	b510      	push	{r4, lr}
  2ed37e:	4b07      	ldr	r3, [pc, #28]	(2ed39c <_ZN4Data15ActorFollowPathD1Ev+0x20>)
  2ed380:	4a07      	ldr	r2, [pc, #28]	(2ed3a0 <_ZN4Data15ActorFollowPathD1Ev+0x24>)
  2ed382:	1c04      	adds	r4, r0, #0
  2ed384:	447b      	add	r3, pc
  2ed386:	589a      	ldr	r2, [r3, r2]
  2ed388:	3208      	adds	r2, #8
  2ed38a:	6002      	str	r2, [r0, #0]
  2ed38c:	68c0      	ldr	r0, [r0, #12]
  2ed38e:	2800      	cmp	r0, #0
  2ed390:	d001      	beq.n	2ed396 <_ZN4Data15ActorFollowPathD1Ev+0x1a>
  2ed392:	f794 f841 	bl	281418 <_ZdaPv>
  2ed396:	1c20      	adds	r0, r4, #0
  2ed398:	bd10      	pop	{r4, pc}
  2ed39a:	46c0      	nop			(mov r8, r8)
  2ed39c:	00386800 	.word	0x00386800
  2ed3a0:	000024d0 	.word	0x000024d0
