/* _ZN14ScriptCommands13ActorWaitStop5setupEv
 * ScriptCommands::ActorWaitStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55489
 * Address: 0x002f1cc1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55489
 * Status: analysis listing
 */

002f1cc0 <_ZN14ScriptCommands13ActorWaitStop5setupEv>:
  2f1cc0:	b510      	push	{r4, lr}
  2f1cc2:	6844      	ldr	r4, [r0, #4]
  2f1cc4:	6941      	ldr	r1, [r0, #20]
  2f1cc6:	1c20      	adds	r0, r4, #0
  2f1cc8:	f7f6 f8d6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1ccc:	6160      	str	r0, [r4, #20]
  2f1cce:	bd10      	pop	{r4, pc}
