/* _ZN14ScriptCommands17ActorStopShooting6createEP6Script
 * ScriptCommands::ActorStopShooting::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49527
 * Address: 0x002fab3d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49527
 * Status: analysis listing
 */

002fab3c <_ZN14ScriptCommands17ActorStopShooting6createEP6Script>:
  2fab3c:	b570      	push	{r4, r5, r6, lr}
  2fab3e:	4b08      	ldr	r3, [pc, #32]	(2fab60 <_ZN14ScriptCommands17ActorStopShooting6createEP6Script+0x24>)
  2fab40:	4908      	ldr	r1, [pc, #32]	(2fab64 <_ZN14ScriptCommands17ActorStopShooting6createEP6Script+0x28>)
  2fab42:	22e2      	movs	r2, #226
  2fab44:	447b      	add	r3, pc
  2fab46:	1c05      	adds	r5, r0, #0
  2fab48:	1859      	adds	r1, r3, r1
  2fab4a:	00d2      	lsls	r2, r2, #3
  2fab4c:	2018      	movs	r0, #24
  2fab4e:	2301      	movs	r3, #1
  2fab50:	f786 fce6 	bl	281520 <_Z11CustomAllocjPKcii>
  2fab54:	1c29      	adds	r1, r5, #0
  2fab56:	1c04      	adds	r4, r0, #0
  2fab58:	f7ee fb00 	bl	2e915c <_ZN14ScriptCommands17ActorStopShootingC1EP6Script>
  2fab5c:	1c20      	adds	r0, r4, #0
  2fab5e:	bd70      	pop	{r4, r5, r6, pc}
  2fab60:	00379040 	.word	0x00379040
  2fab64:	fff48c28 	.word	0xfff48c28
