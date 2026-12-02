/* _ZN4Data19ActorCutoffManeuverD0Ev
 * Data::ActorCutoffManeuver::~ActorCutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64616
 * Address: 0x002f54f5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCutoffManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64616
 * Status: analysis listing
 */

002f54f4 <_ZN4Data19ActorCutoffManeuverD0Ev>:
  2f54f4:	b510      	push	{r4, lr}
  2f54f6:	4b08      	ldr	r3, [pc, #32]	(2f5518 <_ZN4Data19ActorCutoffManeuverD0Ev+0x24>)
  2f54f8:	4a08      	ldr	r2, [pc, #32]	(2f551c <_ZN4Data19ActorCutoffManeuverD0Ev+0x28>)
  2f54fa:	1c04      	adds	r4, r0, #0
  2f54fc:	447b      	add	r3, pc
  2f54fe:	589a      	ldr	r2, [r3, r2]
  2f5500:	3208      	adds	r2, #8
  2f5502:	6002      	str	r2, [r0, #0]
  2f5504:	68c0      	ldr	r0, [r0, #12]
  2f5506:	2800      	cmp	r0, #0
  2f5508:	d001      	beq.n	2f550e <_ZN4Data19ActorCutoffManeuverD0Ev+0x1a>
  2f550a:	f78b ff85 	bl	281418 <_ZdaPv>
  2f550e:	1c20      	adds	r0, r4, #0
  2f5510:	f78b ff88 	bl	281424 <_ZdlPv>
  2f5514:	1c20      	adds	r0, r4, #0
  2f5516:	bd10      	pop	{r4, pc}
  2f5518:	0037e688 	.word	0x0037e688
  2f551c:	00000b38 	.word	0x00000b38
