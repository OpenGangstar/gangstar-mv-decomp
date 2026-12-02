/* _ZN14ScriptCommands13ItemRemoveAll5setupEv
 * ScriptCommands::ItemRemoveAll::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50819
 * Address: 0x002f3679  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50819
 * Status: analysis listing
 */

002f3678 <_ZN14ScriptCommands13ItemRemoveAll5setupEv>:
  2f3678:	b510      	push	{r4, lr}
  2f367a:	f02f f8d5 	bl	322828 <_ZN4Item20removeAllPlacedItemsEv>
  2f367e:	bd10      	pop	{r4, pc}
