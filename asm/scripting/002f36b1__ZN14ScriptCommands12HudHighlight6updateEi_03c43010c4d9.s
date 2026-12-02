/* _ZN14ScriptCommands12HudHighlight6updateEi
 * ScriptCommands::HudHighlight::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57902
 * Address: 0x002f36b1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57902
 * Status: analysis listing
 */

002f36b0 <_ZN14ScriptCommands12HudHighlight6updateEi>:
  2f36b0:	b570      	push	{r4, r5, r6, lr}
  2f36b2:	1c05      	adds	r5, r0, #0
  2f36b4:	f7da fb50 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f36b8:	4c06      	ldr	r4, [pc, #24]	(2f36d4 <_ZN14ScriptCommands12HudHighlight6updateEi+0x24>)
  2f36ba:	6803      	ldr	r3, [r0, #0]
  2f36bc:	447c      	add	r4, pc
  2f36be:	07da      	lsls	r2, r3, #31
  2f36c0:	d505      	bpl.n	2f36ce <_ZN14ScriptCommands12HudHighlight6updateEi+0x1e>
  2f36c2:	4b05      	ldr	r3, [pc, #20]	(2f36d8 <_ZN14ScriptCommands12HudHighlight6updateEi+0x28>)
  2f36c4:	6929      	ldr	r1, [r5, #16]
  2f36c6:	58e3      	ldr	r3, [r4, r3]
  2f36c8:	6818      	ldr	r0, [r3, #0]
  2f36ca:	f7c2 fa9b 	bl	2b5c04 <_ZN11CHudManager5blinkEi>
  2f36ce:	2001      	movs	r0, #1
  2f36d0:	bd70      	pop	{r4, r5, r6, pc}
  2f36d2:	46c0      	nop			(mov r8, r8)
  2f36d4:	003804c8 	.word	0x003804c8
  2f36d8:	000034a4 	.word	0x000034a4
