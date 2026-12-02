/* _ZN14ScriptCommands9ItemPlace6revertEv
 * ScriptCommands::ItemPlace::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53727
 * Address: 0x002f3681  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53727
 * Status: analysis listing
 */

002f3680 <_ZN14ScriptCommands9ItemPlace6revertEv>:
  2f3680:	b510      	push	{r4, lr}
  2f3682:	f02f f8d1 	bl	322828 <_ZN4Item20removeAllPlacedItemsEv>
  2f3686:	bd10      	pop	{r4, pc}
