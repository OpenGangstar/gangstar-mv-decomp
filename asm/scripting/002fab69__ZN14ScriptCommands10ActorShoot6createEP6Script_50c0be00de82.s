/* _ZN14ScriptCommands10ActorShoot6createEP6Script
 * ScriptCommands::ActorShoot::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60672
 * Address: 0x002fab69  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60672
 * Status: analysis listing
 */

002fab68 <_ZN14ScriptCommands10ActorShoot6createEP6Script>:
  2fab68:	b570      	push	{r4, r5, r6, lr}
  2fab6a:	4b08      	ldr	r3, [pc, #32]	(2fab8c <_ZN14ScriptCommands10ActorShoot6createEP6Script+0x24>)
  2fab6c:	4908      	ldr	r1, [pc, #32]	(2fab90 <_ZN14ScriptCommands10ActorShoot6createEP6Script+0x28>)
  2fab6e:	1c05      	adds	r5, r0, #0
  2fab70:	447b      	add	r3, pc
  2fab72:	1859      	adds	r1, r3, r1
  2fab74:	4a07      	ldr	r2, [pc, #28]	(2fab94 <_ZN14ScriptCommands10ActorShoot6createEP6Script+0x2c>)
  2fab76:	2018      	movs	r0, #24
  2fab78:	2301      	movs	r3, #1
  2fab7a:	f786 fcd1 	bl	281520 <_Z11CustomAllocjPKcii>
  2fab7e:	1c29      	adds	r1, r5, #0
  2fab80:	1c04      	adds	r4, r0, #0
  2fab82:	f7ee fac7 	bl	2e9114 <_ZN14ScriptCommands10ActorShootC1EP6Script>
  2fab86:	1c20      	adds	r0, r4, #0
  2fab88:	bd70      	pop	{r4, r5, r6, pc}
  2fab8a:	46c0      	nop			(mov r8, r8)
  2fab8c:	00379014 	.word	0x00379014
  2fab90:	fff48c28 	.word	0xfff48c28
  2fab94:	00000701 	.word	0x00000701
