/* _ZN14ScriptCommands15ActorStartBurst6createEP6Script
 * ScriptCommands::ActorStartBurst::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57108
 * Address: 0x002fab0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57108
 * Status: analysis listing
 */

002fab0c <_ZN14ScriptCommands15ActorStartBurst6createEP6Script>:
  2fab0c:	b570      	push	{r4, r5, r6, lr}
  2fab0e:	4b08      	ldr	r3, [pc, #32]	(2fab30 <_ZN14ScriptCommands15ActorStartBurst6createEP6Script+0x24>)
  2fab10:	4908      	ldr	r1, [pc, #32]	(2fab34 <_ZN14ScriptCommands15ActorStartBurst6createEP6Script+0x28>)
  2fab12:	1c05      	adds	r5, r0, #0
  2fab14:	447b      	add	r3, pc
  2fab16:	1859      	adds	r1, r3, r1
  2fab18:	4a07      	ldr	r2, [pc, #28]	(2fab38 <_ZN14ScriptCommands15ActorStartBurst6createEP6Script+0x2c>)
  2fab1a:	2018      	movs	r0, #24
  2fab1c:	2301      	movs	r3, #1
  2fab1e:	f786 fcff 	bl	281520 <_Z11CustomAllocjPKcii>
  2fab22:	1c29      	adds	r1, r5, #0
  2fab24:	1c04      	adds	r4, r0, #0
  2fab26:	f7ee fb3d 	bl	2e91a4 <_ZN14ScriptCommands15ActorStartBurstC1EP6Script>
  2fab2a:	1c20      	adds	r0, r4, #0
  2fab2c:	bd70      	pop	{r4, r5, r6, pc}
  2fab2e:	46c0      	nop			(mov r8, r8)
  2fab30:	00379070 	.word	0x00379070
  2fab34:	fff48c28 	.word	0xfff48c28
  2fab38:	0000071f 	.word	0x0000071f
