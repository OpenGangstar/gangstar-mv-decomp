/* _ZN14ScriptCommands14ActorSetWeapon6revertEv
 * ScriptCommands::ActorSetWeapon::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46512
 * Address: 0x002f1e55  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46512
 * Status: analysis listing
 */

002f1e54 <_ZN14ScriptCommands14ActorSetWeapon6revertEv>:
  2f1e54:	b510      	push	{r4, lr}
  2f1e56:	1c04      	adds	r4, r0, #0
  2f1e58:	69a1      	ldr	r1, [r4, #24]
  2f1e5a:	6840      	ldr	r0, [r0, #4]
  2f1e5c:	f7f6 f80c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1e60:	6802      	ldr	r2, [r0, #0]
  2f1e62:	23f8      	movs	r3, #248
  2f1e64:	6a21      	ldr	r1, [r4, #32]
  2f1e66:	58d3      	ldr	r3, [r2, r3]
  2f1e68:	4798      	blx	r3
  2f1e6a:	bd10      	pop	{r4, pc}
