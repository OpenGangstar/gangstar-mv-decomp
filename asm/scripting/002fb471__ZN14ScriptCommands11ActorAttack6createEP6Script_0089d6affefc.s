/* _ZN14ScriptCommands11ActorAttack6createEP6Script
 * ScriptCommands::ActorAttack::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65756
 * Address: 0x002fb471  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65756
 * Status: analysis listing
 */

002fb470 <_ZN14ScriptCommands11ActorAttack6createEP6Script>:
  2fb470:	b570      	push	{r4, r5, r6, lr}
  2fb472:	4b08      	ldr	r3, [pc, #32]	(2fb494 <_ZN14ScriptCommands11ActorAttack6createEP6Script+0x24>)
  2fb474:	4908      	ldr	r1, [pc, #32]	(2fb498 <_ZN14ScriptCommands11ActorAttack6createEP6Script+0x28>)
  2fb476:	1c05      	adds	r5, r0, #0
  2fb478:	447b      	add	r3, pc
  2fb47a:	1859      	adds	r1, r3, r1
  2fb47c:	2275      	movs	r2, #117
  2fb47e:	2028      	movs	r0, #40
  2fb480:	2301      	movs	r3, #1
  2fb482:	f786 f84d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb486:	1c29      	adds	r1, r5, #0
  2fb488:	1c04      	adds	r4, r0, #0
  2fb48a:	f7ec ff01 	bl	2e8290 <_ZN14ScriptCommands11ActorAttackC1EP6Script>
  2fb48e:	1c20      	adds	r0, r4, #0
  2fb490:	bd70      	pop	{r4, r5, r6, pc}
  2fb492:	46c0      	nop			(mov r8, r8)
  2fb494:	0037870c 	.word	0x0037870c
  2fb498:	fff48c28 	.word	0xfff48c28
