/* _ZN4Data19ActorCutoffManeuverD1Ev
 * Data::ActorCutoffManeuver::~ActorCutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71387
 * Address: 0x002ed07d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCutoffManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71387
 * Status: analysis listing
 */

002ed07c <_ZN4Data19ActorCutoffManeuverD1Ev>:
  2ed07c:	b510      	push	{r4, lr}
  2ed07e:	4b07      	ldr	r3, [pc, #28]	(2ed09c <_ZN4Data19ActorCutoffManeuverD1Ev+0x20>)
  2ed080:	4a07      	ldr	r2, [pc, #28]	(2ed0a0 <_ZN4Data19ActorCutoffManeuverD1Ev+0x24>)
  2ed082:	1c04      	adds	r4, r0, #0
  2ed084:	447b      	add	r3, pc
  2ed086:	589a      	ldr	r2, [r3, r2]
  2ed088:	3208      	adds	r2, #8
  2ed08a:	6002      	str	r2, [r0, #0]
  2ed08c:	68c0      	ldr	r0, [r0, #12]
  2ed08e:	2800      	cmp	r0, #0
  2ed090:	d001      	beq.n	2ed096 <_ZN4Data19ActorCutoffManeuverD1Ev+0x1a>
  2ed092:	f794 f9c1 	bl	281418 <_ZdaPv>
  2ed096:	1c20      	adds	r0, r4, #0
  2ed098:	bd10      	pop	{r4, pc}
  2ed09a:	46c0      	nop			(mov r8, r8)
  2ed09c:	00386b00 	.word	0x00386b00
  2ed0a0:	00000b38 	.word	0x00000b38
