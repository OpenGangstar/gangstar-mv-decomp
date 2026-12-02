/* _ZN14ScriptCommands14MissionStoreID6createEP6Script
 * ScriptCommands::MissionStoreID::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69505
 * Address: 0x002fc001  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69505
 * Status: analysis listing
 */

002fc000 <_ZN14ScriptCommands14MissionStoreID6createEP6Script>:
  2fc000:	b570      	push	{r4, r5, r6, lr}
  2fc002:	4b08      	ldr	r3, [pc, #32]	(2fc024 <_ZN14ScriptCommands14MissionStoreID6createEP6Script+0x24>)
  2fc004:	4908      	ldr	r1, [pc, #32]	(2fc028 <_ZN14ScriptCommands14MissionStoreID6createEP6Script+0x28>)
  2fc006:	1c05      	adds	r5, r0, #0
  2fc008:	447b      	add	r3, pc
  2fc00a:	1859      	adds	r1, r3, r1
  2fc00c:	4a07      	ldr	r2, [pc, #28]	(2fc02c <_ZN14ScriptCommands14MissionStoreID6createEP6Script+0x2c>)
  2fc00e:	2014      	movs	r0, #20
  2fc010:	2301      	movs	r3, #1
  2fc012:	f785 fa85 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc016:	1c29      	adds	r1, r5, #0
  2fc018:	1c04      	adds	r4, r0, #0
  2fc01a:	f7ee f811 	bl	2ea040 <_ZN14ScriptCommands14MissionStoreIDC1EP6Script>
  2fc01e:	1c20      	adds	r0, r4, #0
  2fc020:	bd70      	pop	{r4, r5, r6, pc}
  2fc022:	46c0      	nop			(mov r8, r8)
  2fc024:	00377b7c 	.word	0x00377b7c
  2fc028:	fff48c28 	.word	0xfff48c28
  2fc02c:	00000d07 	.word	0x00000d07
