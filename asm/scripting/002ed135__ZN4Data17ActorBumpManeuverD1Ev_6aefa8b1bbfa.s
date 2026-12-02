/* _ZN4Data17ActorBumpManeuverD1Ev
 * Data::ActorBumpManeuver::~ActorBumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54425
 * Address: 0x002ed135  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorBumpManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54425
 * Status: analysis listing
 */

002ed134 <_ZN4Data17ActorBumpManeuverD1Ev>:
  2ed134:	b510      	push	{r4, lr}
  2ed136:	4b07      	ldr	r3, [pc, #28]	(2ed154 <_ZN4Data17ActorBumpManeuverD1Ev+0x20>)
  2ed138:	4a07      	ldr	r2, [pc, #28]	(2ed158 <_ZN4Data17ActorBumpManeuverD1Ev+0x24>)
  2ed13a:	1c04      	adds	r4, r0, #0
  2ed13c:	447b      	add	r3, pc
  2ed13e:	589a      	ldr	r2, [r3, r2]
  2ed140:	3208      	adds	r2, #8
  2ed142:	6002      	str	r2, [r0, #0]
  2ed144:	68c0      	ldr	r0, [r0, #12]
  2ed146:	2800      	cmp	r0, #0
  2ed148:	d001      	beq.n	2ed14e <_ZN4Data17ActorBumpManeuverD1Ev+0x1a>
  2ed14a:	f794 f965 	bl	281418 <_ZdaPv>
  2ed14e:	1c20      	adds	r0, r4, #0
  2ed150:	bd10      	pop	{r4, pc}
  2ed152:	46c0      	nop			(mov r8, r8)
  2ed154:	00386a48 	.word	0x00386a48
  2ed158:	00001a64 	.word	0x00001a64
