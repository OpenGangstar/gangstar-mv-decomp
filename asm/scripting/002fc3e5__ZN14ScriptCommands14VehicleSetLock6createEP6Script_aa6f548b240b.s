/* _ZN14ScriptCommands14VehicleSetLock6createEP6Script
 * ScriptCommands::VehicleSetLock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48019
 * Address: 0x002fc3e5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48019
 * Status: analysis listing
 */

002fc3e4 <_ZN14ScriptCommands14VehicleSetLock6createEP6Script>:
  2fc3e4:	b570      	push	{r4, r5, r6, lr}
  2fc3e6:	4b08      	ldr	r3, [pc, #32]	(2fc408 <_ZN14ScriptCommands14VehicleSetLock6createEP6Script+0x24>)
  2fc3e8:	4908      	ldr	r1, [pc, #32]	(2fc40c <_ZN14ScriptCommands14VehicleSetLock6createEP6Script+0x28>)
  2fc3ea:	1c05      	adds	r5, r0, #0
  2fc3ec:	447b      	add	r3, pc
  2fc3ee:	1859      	adds	r1, r3, r1
  2fc3f0:	4a07      	ldr	r2, [pc, #28]	(2fc410 <_ZN14ScriptCommands14VehicleSetLock6createEP6Script+0x2c>)
  2fc3f2:	201c      	movs	r0, #28
  2fc3f4:	2301      	movs	r3, #1
  2fc3f6:	f785 f893 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc3fa:	1c29      	adds	r1, r5, #0
  2fc3fc:	1c04      	adds	r4, r0, #0
  2fc3fe:	f7ed faff 	bl	2e9a00 <_ZN14ScriptCommands14VehicleSetLockC1EP6Script>
  2fc402:	1c20      	adds	r0, r4, #0
  2fc404:	bd70      	pop	{r4, r5, r6, pc}
  2fc406:	46c0      	nop			(mov r8, r8)
  2fc408:	00377798 	.word	0x00377798
  2fc40c:	fff48c28 	.word	0xfff48c28
  2fc410:	000009b6 	.word	0x000009b6
