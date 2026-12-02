/* _ZN14ScriptCommands15ObjectToProtect6revertEv
 * ScriptCommands::ObjectToProtect::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49926
 * Address: 0x002f2f81  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49926
 * Status: analysis listing
 */

002f2f80 <_ZN14ScriptCommands15ObjectToProtect6revertEv>:
  2f2f80:	b510      	push	{r4, lr}
  2f2f82:	1c03      	adds	r3, r0, #0
  2f2f84:	6999      	ldr	r1, [r3, #24]
  2f2f86:	6840      	ldr	r0, [r0, #4]
  2f2f88:	f7f4 ff76 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2f8c:	1c04      	adds	r4, r0, #0
  2f2f8e:	f7da fee3 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2f92:	1c21      	adds	r1, r4, #0
  2f2f94:	f7db fab8 	bl	2ce508 <_ZN12StoryManager19removeProtectTargetEP11LevelObject>
  2f2f98:	bd10      	pop	{r4, pc}
