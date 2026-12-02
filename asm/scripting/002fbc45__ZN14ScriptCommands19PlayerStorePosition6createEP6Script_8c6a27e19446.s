/* _ZN14ScriptCommands19PlayerStorePosition6createEP6Script
 * ScriptCommands::PlayerStorePosition::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52088
 * Address: 0x002fbc45  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52088
 * Status: analysis listing
 */

002fbc44 <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script>:
  2fbc44:	b570      	push	{r4, r5, r6, lr}
  2fbc46:	4b08      	ldr	r3, [pc, #32]	(2fbc68 <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script+0x24>)
  2fbc48:	4908      	ldr	r1, [pc, #32]	(2fbc6c <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script+0x28>)
  2fbc4a:	1c05      	adds	r5, r0, #0
  2fbc4c:	447b      	add	r3, pc
  2fbc4e:	1859      	adds	r1, r3, r1
  2fbc50:	4a07      	ldr	r2, [pc, #28]	(2fbc70 <_ZN14ScriptCommands19PlayerStorePosition6createEP6Script+0x2c>)
  2fbc52:	2010      	movs	r0, #16
  2fbc54:	2301      	movs	r3, #1
  2fbc56:	f785 fc63 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbc5a:	1c29      	adds	r1, r5, #0
  2fbc5c:	1c04      	adds	r4, r0, #0
  2fbc5e:	f7ee fccf 	bl	2ea600 <_ZN14ScriptCommands19PlayerStorePositionC1EP6Script>
  2fbc62:	1c20      	adds	r0, r4, #0
  2fbc64:	bd70      	pop	{r4, r5, r6, pc}
  2fbc66:	46c0      	nop			(mov r8, r8)
  2fbc68:	00377f38 	.word	0x00377f38
  2fbc6c:	fff48c28 	.word	0xfff48c28
  2fbc70:	00000f88 	.word	0x00000f88
