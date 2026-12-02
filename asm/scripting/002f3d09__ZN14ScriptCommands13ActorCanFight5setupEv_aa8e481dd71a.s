/* _ZN14ScriptCommands13ActorCanFight5setupEv
 * ScriptCommands::ActorCanFight::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67976
 * Address: 0x002f3d09  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67976
 * Status: analysis listing
 */

002f3d08 <_ZN14ScriptCommands13ActorCanFight5setupEv>:
  2f3d08:	b570      	push	{r4, r5, r6, lr}
  2f3d0a:	1c04      	adds	r4, r0, #0
  2f3d0c:	69a1      	ldr	r1, [r4, #24]
  2f3d0e:	6840      	ldr	r0, [r0, #4]
  2f3d10:	f7f4 f8b2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3d14:	7c21      	ldrb	r1, [r4, #16]
  2f3d16:	1c05      	adds	r5, r0, #0
  2f3d18:	f018 fb82 	bl	30c420 <_ZN9Character11setCanFightEb>
  2f3d1c:	1c28      	adds	r0, r5, #0
  2f3d1e:	7c61      	ldrb	r1, [r4, #17]
  2f3d20:	f018 fb8a 	bl	30c438 <_ZN9Character17setCanFightPlayerEb>
  2f3d24:	bd70      	pop	{r4, r5, r6, pc}
