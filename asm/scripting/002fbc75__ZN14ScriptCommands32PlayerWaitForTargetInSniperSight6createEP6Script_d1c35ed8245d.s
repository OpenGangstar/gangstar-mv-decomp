/* _ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script
 * ScriptCommands::PlayerWaitForTargetInSniperSight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66198
 * Address: 0x002fbc75  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66198
 * Status: analysis listing
 */

002fbc74 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script>:
  2fbc74:	b570      	push	{r4, r5, r6, lr}
  2fbc76:	4b08      	ldr	r3, [pc, #32]	(2fbc98 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script+0x24>)
  2fbc78:	4908      	ldr	r1, [pc, #32]	(2fbc9c <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script+0x28>)
  2fbc7a:	1c05      	adds	r5, r0, #0
  2fbc7c:	447b      	add	r3, pc
  2fbc7e:	1859      	adds	r1, r3, r1
  2fbc80:	4a07      	ldr	r2, [pc, #28]	(2fbca0 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSight6createEP6Script+0x2c>)
  2fbc82:	201c      	movs	r0, #28
  2fbc84:	2301      	movs	r3, #1
  2fbc86:	f785 fc4b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbc8a:	1c29      	adds	r1, r5, #0
  2fbc8c:	1c04      	adds	r4, r0, #0
  2fbc8e:	f7ee fc93 	bl	2ea5b8 <_ZN14ScriptCommands32PlayerWaitForTargetInSniperSightC1EP6Script>
  2fbc92:	1c20      	adds	r0, r4, #0
  2fbc94:	bd70      	pop	{r4, r5, r6, pc}
  2fbc96:	46c0      	nop			(mov r8, r8)
  2fbc98:	00377f08 	.word	0x00377f08
  2fbc9c:	fff48c28 	.word	0xfff48c28
  2fbca0:	00000f68 	.word	0x00000f68
