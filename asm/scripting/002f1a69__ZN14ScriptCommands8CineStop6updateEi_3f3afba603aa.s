/* _ZN14ScriptCommands8CineStop6updateEi
 * ScriptCommands::CineStop::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66736
 * Address: 0x002f1a69  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66736
 * Status: analysis listing
 */

002f1a68 <_ZN14ScriptCommands8CineStop6updateEi>:
  2f1a68:	b510      	push	{r4, lr}
  2f1a6a:	f017 f98d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f1a6e:	68c0      	ldr	r0, [r0, #12]
  2f1a70:	4243      	negs	r3, r0
  2f1a72:	4158      	adcs	r0, r3
  2f1a74:	bd10      	pop	{r4, pc}
