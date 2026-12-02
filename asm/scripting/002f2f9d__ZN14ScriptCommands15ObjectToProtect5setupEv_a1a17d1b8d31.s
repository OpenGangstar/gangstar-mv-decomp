/* _ZN14ScriptCommands15ObjectToProtect5setupEv
 * ScriptCommands::ObjectToProtect::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53412
 * Address: 0x002f2f9d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53412
 * Status: analysis listing
 */

002f2f9c <_ZN14ScriptCommands15ObjectToProtect5setupEv>:
  2f2f9c:	b570      	push	{r4, r5, r6, lr}
  2f2f9e:	1c04      	adds	r4, r0, #0
  2f2fa0:	69a1      	ldr	r1, [r4, #24]
  2f2fa2:	6840      	ldr	r0, [r0, #4]
  2f2fa4:	f7f4 ff68 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2fa8:	1c05      	adds	r5, r0, #0
  2f2faa:	f7da fed5 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2fae:	1c29      	adds	r1, r5, #0
  2f2fb0:	6922      	ldr	r2, [r4, #16]
  2f2fb2:	f7db fa6f 	bl	2ce494 <_ZN12StoryManager16addProtectTargetEP11LevelObjecti>
  2f2fb6:	bd70      	pop	{r4, r5, r6, pc}
