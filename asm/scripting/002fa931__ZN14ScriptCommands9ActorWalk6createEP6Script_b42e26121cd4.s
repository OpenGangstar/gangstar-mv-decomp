/* _ZN14ScriptCommands9ActorWalk6createEP6Script
 * ScriptCommands::ActorWalk::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62329
 * Address: 0x002fa931  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62329
 * Status: analysis listing
 */

002fa930 <_ZN14ScriptCommands9ActorWalk6createEP6Script>:
  2fa930:	b570      	push	{r4, r5, r6, lr}
  2fa932:	4b08      	ldr	r3, [pc, #32]	(2fa954 <_ZN14ScriptCommands9ActorWalk6createEP6Script+0x24>)
  2fa934:	4908      	ldr	r1, [pc, #32]	(2fa958 <_ZN14ScriptCommands9ActorWalk6createEP6Script+0x28>)
  2fa936:	1c05      	adds	r5, r0, #0
  2fa938:	447b      	add	r3, pc
  2fa93a:	1859      	adds	r1, r3, r1
  2fa93c:	4a07      	ldr	r2, [pc, #28]	(2fa95c <_ZN14ScriptCommands9ActorWalk6createEP6Script+0x2c>)
  2fa93e:	201c      	movs	r0, #28
  2fa940:	2301      	movs	r3, #1
  2fa942:	f786 fded 	bl	281520 <_Z11CustomAllocjPKcii>
  2fa946:	1c29      	adds	r1, r5, #0
  2fa948:	1c04      	adds	r4, r0, #0
  2fa94a:	f7ee fd93 	bl	2e9474 <_ZN14ScriptCommands9ActorWalkC1EP6Script>
  2fa94e:	1c20      	adds	r0, r4, #0
  2fa950:	bd70      	pop	{r4, r5, r6, pc}
  2fa952:	46c0      	nop			(mov r8, r8)
  2fa954:	0037924c 	.word	0x0037924c
  2fa958:	fff48c28 	.word	0xfff48c28
  2fa95c:	000007fb 	.word	0x000007fb
