/* _ZN14ScriptCommands14ActorWaitGetIn5setupEv
 * ScriptCommands::ActorWaitGetIn::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68397
 * Address: 0x002f1ce1  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68397
 * Status: analysis listing
 */

002f1ce0 <_ZN14ScriptCommands14ActorWaitGetIn5setupEv>:
  2f1ce0:	b510      	push	{r4, lr}
  2f1ce2:	6844      	ldr	r4, [r0, #4]
  2f1ce4:	6941      	ldr	r1, [r0, #20]
  2f1ce6:	1c20      	adds	r0, r4, #0
  2f1ce8:	f7f6 f8c6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1cec:	6160      	str	r0, [r4, #20]
  2f1cee:	bd10      	pop	{r4, pc}
