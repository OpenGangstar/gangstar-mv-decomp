/* _ZN14ScriptCommands19PlayerStorePosition5setupEv
 * ScriptCommands::PlayerStorePosition::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70588
 * Address: 0x002f2c65  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70588
 * Status: analysis listing
 */

002f2c64 <_ZN14ScriptCommands19PlayerStorePosition5setupEv>:
  2f2c64:	b510      	push	{r4, lr}
  2f2c66:	4b04      	ldr	r3, [pc, #16]	(2f2c78 <_ZN14ScriptCommands19PlayerStorePosition5setupEv+0x14>)
  2f2c68:	4a04      	ldr	r2, [pc, #16]	(2f2c7c <_ZN14ScriptCommands19PlayerStorePosition5setupEv+0x18>)
  2f2c6a:	447b      	add	r3, pc
  2f2c6c:	589b      	ldr	r3, [r3, r2]
  2f2c6e:	6818      	ldr	r0, [r3, #0]
  2f2c70:	f034 fd76 	bl	327760 <_ZN6Player13storePositionEv>
  2f2c74:	bd10      	pop	{r4, pc}
  2f2c76:	46c0      	nop			(mov r8, r8)
  2f2c78:	00380f1a 	.word	0x00380f1a
  2f2c7c:	00002844 	.word	0x00002844
