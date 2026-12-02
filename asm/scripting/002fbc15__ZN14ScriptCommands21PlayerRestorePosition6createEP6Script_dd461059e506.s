/* _ZN14ScriptCommands21PlayerRestorePosition6createEP6Script
 * ScriptCommands::PlayerRestorePosition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48476
 * Address: 0x002fbc15  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48476
 * Status: analysis listing
 */

002fbc14 <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script>:
  2fbc14:	b570      	push	{r4, r5, r6, lr}
  2fbc16:	4b08      	ldr	r3, [pc, #32]	(2fbc38 <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script+0x24>)
  2fbc18:	4908      	ldr	r1, [pc, #32]	(2fbc3c <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script+0x28>)
  2fbc1a:	1c05      	adds	r5, r0, #0
  2fbc1c:	447b      	add	r3, pc
  2fbc1e:	1859      	adds	r1, r3, r1
  2fbc20:	4a07      	ldr	r2, [pc, #28]	(2fbc40 <_ZN14ScriptCommands21PlayerRestorePosition6createEP6Script+0x2c>)
  2fbc22:	2010      	movs	r0, #16
  2fbc24:	2301      	movs	r3, #1
  2fbc26:	f785 fc7b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbc2a:	1c29      	adds	r1, r5, #0
  2fbc2c:	1c04      	adds	r4, r0, #0
  2fbc2e:	f7ee fd0b 	bl	2ea648 <_ZN14ScriptCommands21PlayerRestorePositionC1EP6Script>
  2fbc32:	1c20      	adds	r0, r4, #0
  2fbc34:	bd70      	pop	{r4, r5, r6, pc}
  2fbc36:	46c0      	nop			(mov r8, r8)
  2fbc38:	00377f68 	.word	0x00377f68
  2fbc3c:	fff48c28 	.word	0xfff48c28
  2fbc40:	00000f94 	.word	0x00000f94
