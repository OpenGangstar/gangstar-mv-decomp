/* _ZN14ScriptCommands14ObjectToEscape6revertEv
 * ScriptCommands::ObjectToEscape::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70072
 * Address: 0x002f2fb9  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70072
 * Status: analysis listing
 */

002f2fb8 <_ZN14ScriptCommands14ObjectToEscape6revertEv>:
  2f2fb8:	b570      	push	{r4, r5, r6, lr}
  2f2fba:	1c04      	adds	r4, r0, #0
  2f2fbc:	69e1      	ldr	r1, [r4, #28]
  2f2fbe:	6840      	ldr	r0, [r0, #4]
  2f2fc0:	f7f4 ff5a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2fc4:	7c23      	ldrb	r3, [r4, #16]
  2f2fc6:	1c05      	adds	r5, r0, #0
  2f2fc8:	2b00      	cmp	r3, #0
  2f2fca:	d008      	beq.n	2f2fde <_ZN14ScriptCommands14ObjectToEscape6revertEv+0x26>
  2f2fcc:	2101      	movs	r1, #1
  2f2fce:	4249      	negs	r1, r1
  2f2fd0:	f7ae fe7e 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2f2fd4:	1c28      	adds	r0, r5, #0
  2f2fd6:	2100      	movs	r1, #0
  2f2fd8:	2201      	movs	r2, #1
  2f2fda:	f7c3 fcaf 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2f2fde:	f7da febb 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f2fe2:	1c29      	adds	r1, r5, #0
  2f2fe4:	f7db faac 	bl	2ce540 <_ZN12StoryManager18removeEscapeTargetEPK11LevelObject>
  2f2fe8:	bd70      	pop	{r4, r5, r6, pc}
