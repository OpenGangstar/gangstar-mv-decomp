/* _ZN4Data16ActorPitManeuverD1Ev
 * Data::ActorPitManeuver::~ActorPitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58197
 * Address: 0x002ecfc5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorPitManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58197
 * Status: analysis listing
 */

002ecfc4 <_ZN4Data16ActorPitManeuverD1Ev>:
  2ecfc4:	b510      	push	{r4, lr}
  2ecfc6:	4b07      	ldr	r3, [pc, #28]	(2ecfe4 <_ZN4Data16ActorPitManeuverD1Ev+0x20>)
  2ecfc8:	4a07      	ldr	r2, [pc, #28]	(2ecfe8 <_ZN4Data16ActorPitManeuverD1Ev+0x24>)
  2ecfca:	1c04      	adds	r4, r0, #0
  2ecfcc:	447b      	add	r3, pc
  2ecfce:	589a      	ldr	r2, [r3, r2]
  2ecfd0:	3208      	adds	r2, #8
  2ecfd2:	6002      	str	r2, [r0, #0]
  2ecfd4:	68c0      	ldr	r0, [r0, #12]
  2ecfd6:	2800      	cmp	r0, #0
  2ecfd8:	d001      	beq.n	2ecfde <_ZN4Data16ActorPitManeuverD1Ev+0x1a>
  2ecfda:	f794 fa1d 	bl	281418 <_ZdaPv>
  2ecfde:	1c20      	adds	r0, r4, #0
  2ecfe0:	bd10      	pop	{r4, pc}
  2ecfe2:	46c0      	nop			(mov r8, r8)
  2ecfe4:	00386bb8 	.word	0x00386bb8
  2ecfe8:	00001c0c 	.word	0x00001c0c
