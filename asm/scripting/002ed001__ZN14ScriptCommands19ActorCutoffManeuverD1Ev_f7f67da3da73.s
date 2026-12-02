/* _ZN14ScriptCommands19ActorCutoffManeuverD1Ev
 * ScriptCommands::ActorCutoffManeuver::~ActorCutoffManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51216
 * Address: 0x002ed001  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51216
 * Status: analysis listing
 */

002ed000 <_ZN14ScriptCommands19ActorCutoffManeuverD1Ev>:
  2ed000:	b510      	push	{r4, lr}
  2ed002:	4b09      	ldr	r3, [pc, #36]	(2ed028 <_ZN14ScriptCommands19ActorCutoffManeuverD1Ev+0x28>)
  2ed004:	4a09      	ldr	r2, [pc, #36]	(2ed02c <_ZN14ScriptCommands19ActorCutoffManeuverD1Ev+0x2c>)
  2ed006:	1c04      	adds	r4, r0, #0
  2ed008:	447b      	add	r3, pc
  2ed00a:	589a      	ldr	r2, [r3, r2]
  2ed00c:	3208      	adds	r2, #8
  2ed00e:	6002      	str	r2, [r0, #0]
  2ed010:	4a07      	ldr	r2, [pc, #28]	(2ed030 <_ZN14ScriptCommands19ActorCutoffManeuverD1Ev+0x30>)
  2ed012:	589a      	ldr	r2, [r3, r2]
  2ed014:	3208      	adds	r2, #8
  2ed016:	6082      	str	r2, [r0, #8]
  2ed018:	6940      	ldr	r0, [r0, #20]
  2ed01a:	2800      	cmp	r0, #0
  2ed01c:	d001      	beq.n	2ed022 <_ZN14ScriptCommands19ActorCutoffManeuverD1Ev+0x22>
  2ed01e:	f794 f9fb 	bl	281418 <_ZdaPv>
  2ed022:	1c20      	adds	r0, r4, #0
  2ed024:	bd10      	pop	{r4, pc}
  2ed026:	46c0      	nop			(mov r8, r8)
  2ed028:	00386b7c 	.word	0x00386b7c
  2ed02c:	00002638 	.word	0x00002638
  2ed030:	00000b38 	.word	0x00000b38
