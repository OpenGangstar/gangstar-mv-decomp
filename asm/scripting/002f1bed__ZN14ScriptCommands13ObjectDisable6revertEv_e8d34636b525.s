/* _ZN14ScriptCommands13ObjectDisable6revertEv
 * ScriptCommands::ObjectDisable::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72074
 * Address: 0x002f1bed  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72074
 * Status: analysis listing
 */

002f1bec <_ZN14ScriptCommands13ObjectDisable6revertEv>:
  2f1bec:	b510      	push	{r4, lr}
  2f1bee:	1c03      	adds	r3, r0, #0
  2f1bf0:	6959      	ldr	r1, [r3, #20]
  2f1bf2:	6840      	ldr	r0, [r0, #4]
  2f1bf4:	f7f6 f940 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1bf8:	6802      	ldr	r2, [r0, #0]
  2f1bfa:	23a8      	movs	r3, #168
  2f1bfc:	58d3      	ldr	r3, [r2, r3]
  2f1bfe:	4798      	blx	r3
  2f1c00:	bd10      	pop	{r4, pc}
