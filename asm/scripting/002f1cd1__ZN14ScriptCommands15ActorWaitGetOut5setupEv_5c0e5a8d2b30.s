/* _ZN14ScriptCommands15ActorWaitGetOut5setupEv
 * ScriptCommands::ActorWaitGetOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46752
 * Address: 0x002f1cd1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46752
 * Status: analysis listing
 */

002f1cd0 <_ZN14ScriptCommands15ActorWaitGetOut5setupEv>:
  2f1cd0:	b510      	push	{r4, lr}
  2f1cd2:	6844      	ldr	r4, [r0, #4]
  2f1cd4:	6941      	ldr	r1, [r0, #20]
  2f1cd6:	1c20      	adds	r0, r4, #0
  2f1cd8:	f7f6 f8ce 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1cdc:	6160      	str	r0, [r4, #20]
  2f1cde:	bd10      	pop	{r4, pc}
