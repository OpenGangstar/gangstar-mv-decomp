/* _ZN14ScriptCommands6Dialog14soundCompletedEi
 * ScriptCommands::Dialog::soundCompleted(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69332
 * Address: 0x002e9d71  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69332
 * Status: analysis listing
 */

002e9d70 <_ZN14ScriptCommands6Dialog14soundCompletedEi>:
  2e9d70:	2201      	movs	r2, #1
  2e9d72:	2344      	movs	r3, #68
  2e9d74:	6401      	str	r1, [r0, #64]
  2e9d76:	54c2      	strb	r2, [r0, r3]
  2e9d78:	4770      	bx	lr
