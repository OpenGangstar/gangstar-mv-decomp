/* _ZN14ScriptCommands17ActorArrestTarget5setupEv
 * ScriptCommands::ActorArrestTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55501
 * Address: 0x002f1e45  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55501
 * Status: analysis listing
 */

002f1e44 <_ZN14ScriptCommands17ActorArrestTarget5setupEv>:
  2f1e44:	b510      	push	{r4, lr}
  2f1e46:	6844      	ldr	r4, [r0, #4]
  2f1e48:	6941      	ldr	r1, [r0, #20]
  2f1e4a:	1c20      	adds	r0, r4, #0
  2f1e4c:	f7f6 f814 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1e50:	6160      	str	r0, [r4, #20]
  2f1e52:	bd10      	pop	{r4, pc}
