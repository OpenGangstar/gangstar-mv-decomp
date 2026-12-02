/* _ZN14ScriptCommands17ObjectSetProperty5setupEv
 * ScriptCommands::ObjectSetProperty::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52159
 * Address: 0x002ea221  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52159
 * Status: analysis listing
 */

002ea220 <_ZN14ScriptCommands17ObjectSetProperty5setupEv>:
  2ea220:	b510      	push	{r4, lr}
  2ea222:	6842      	ldr	r2, [r0, #4]
  2ea224:	1c03      	adds	r3, r0, #0
  2ea226:	6919      	ldr	r1, [r3, #16]
  2ea228:	6950      	ldr	r0, [r2, #20]
  2ea22a:	69da      	ldr	r2, [r3, #28]
  2ea22c:	6804      	ldr	r4, [r0, #0]
  2ea22e:	6ba3      	ldr	r3, [r4, #56]
  2ea230:	4798      	blx	r3
  2ea232:	bd10      	pop	{r4, pc}
