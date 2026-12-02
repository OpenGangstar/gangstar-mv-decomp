/* _ZN14ScriptCommands14ActorDriveWell6createEP6Script
 * ScriptCommands::ActorDriveWell::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50670
 * Address: 0x002fb101  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50670
 * Status: analysis listing
 */

002fb100 <_ZN14ScriptCommands14ActorDriveWell6createEP6Script>:
  2fb100:	b570      	push	{r4, r5, r6, lr}
  2fb102:	4b08      	ldr	r3, [pc, #32]	(2fb124 <_ZN14ScriptCommands14ActorDriveWell6createEP6Script+0x24>)
  2fb104:	4908      	ldr	r1, [pc, #32]	(2fb128 <_ZN14ScriptCommands14ActorDriveWell6createEP6Script+0x28>)
  2fb106:	22f0      	movs	r2, #240
  2fb108:	447b      	add	r3, pc
  2fb10a:	1c05      	adds	r5, r0, #0
  2fb10c:	1859      	adds	r1, r3, r1
  2fb10e:	0092      	lsls	r2, r2, #2
  2fb110:	2010      	movs	r0, #16
  2fb112:	2301      	movs	r3, #1
  2fb114:	f786 fa04 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb118:	1c29      	adds	r1, r5, #0
  2fb11a:	1c04      	adds	r4, r0, #0
  2fb11c:	f7ed fb74 	bl	2e8808 <_ZN14ScriptCommands14ActorDriveWellC1EP6Script>
  2fb120:	1c20      	adds	r0, r4, #0
  2fb122:	bd70      	pop	{r4, r5, r6, pc}
  2fb124:	00378a7c 	.word	0x00378a7c
  2fb128:	fff48c28 	.word	0xfff48c28
