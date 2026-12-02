/* _ZN4Data11ActorCombatD1Ev
 * Data::ActorCombat::~ActorCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47268
 * Address: 0x002eed05  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCombat
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47268
 * Status: analysis listing
 */

002eed04 <_ZN4Data11ActorCombatD1Ev>:
  2eed04:	b510      	push	{r4, lr}
  2eed06:	4b07      	ldr	r3, [pc, #28]	(2eed24 <_ZN4Data11ActorCombatD1Ev+0x20>)
  2eed08:	4a07      	ldr	r2, [pc, #28]	(2eed28 <_ZN4Data11ActorCombatD1Ev+0x24>)
  2eed0a:	1c04      	adds	r4, r0, #0
  2eed0c:	447b      	add	r3, pc
  2eed0e:	589a      	ldr	r2, [r3, r2]
  2eed10:	3208      	adds	r2, #8
  2eed12:	6002      	str	r2, [r0, #0]
  2eed14:	68c0      	ldr	r0, [r0, #12]
  2eed16:	2800      	cmp	r0, #0
  2eed18:	d001      	beq.n	2eed1e <_ZN4Data11ActorCombatD1Ev+0x1a>
  2eed1a:	f792 fb7d 	bl	281418 <_ZdaPv>
  2eed1e:	1c20      	adds	r0, r4, #0
  2eed20:	bd10      	pop	{r4, pc}
  2eed22:	46c0      	nop			(mov r8, r8)
  2eed24:	00384e78 	.word	0x00384e78
  2eed28:	00000e38 	.word	0x00000e38
