/* _ZN14ScriptCommands12ActorDriveToD1Ev
 * ScriptCommands::ActorDriveTo::~ActorDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69645
 * Address: 0x002eca51  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69645
 * Status: analysis listing
 */

002eca50 <_ZN14ScriptCommands12ActorDriveToD1Ev>:
  2eca50:	b510      	push	{r4, lr}
  2eca52:	4b07      	ldr	r3, [pc, #28]	(2eca70 <_ZN14ScriptCommands12ActorDriveToD1Ev+0x20>)
  2eca54:	4a07      	ldr	r2, [pc, #28]	(2eca74 <_ZN14ScriptCommands12ActorDriveToD1Ev+0x24>)
  2eca56:	1c04      	adds	r4, r0, #0
  2eca58:	447b      	add	r3, pc
  2eca5a:	589a      	ldr	r2, [r3, r2]
  2eca5c:	1c13      	adds	r3, r2, #0
  2eca5e:	3308      	adds	r3, #8
  2eca60:	323c      	adds	r2, #60
  2eca62:	6003      	str	r3, [r0, #0]
  2eca64:	6082      	str	r2, [r0, #8]
  2eca66:	3008      	adds	r0, #8
  2eca68:	f7ff ffd0 	bl	2eca0c <_ZN4Data12ActorDriveToD2Ev>
  2eca6c:	1c20      	adds	r0, r4, #0
  2eca6e:	bd10      	pop	{r4, pc}
  2eca70:	0038712c 	.word	0x0038712c
  2eca74:	0000235c 	.word	0x0000235c
