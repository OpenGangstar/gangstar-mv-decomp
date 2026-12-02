/* _ZN14ScriptCommands12ActorCopStop5setupEv
 * ScriptCommands::ActorCopStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66877
 * Address: 0x002f4455  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66877
 * Status: analysis listing
 */

002f4454 <_ZN14ScriptCommands12ActorCopStop5setupEv>:
  2f4454:	b510      	push	{r4, lr}
  2f4456:	1c03      	adds	r3, r0, #0
  2f4458:	6959      	ldr	r1, [r3, #20]
  2f445a:	6840      	ldr	r0, [r0, #4]
  2f445c:	f7f3 fd0c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4460:	f01b fbfe 	bl	30fc60 <_ZN9Character7copStopEv>
  2f4464:	bd10      	pop	{r4, pc}
