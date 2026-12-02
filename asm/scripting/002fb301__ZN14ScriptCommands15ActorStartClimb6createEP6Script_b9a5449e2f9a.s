/* _ZN14ScriptCommands15ActorStartClimb6createEP6Script
 * ScriptCommands::ActorStartClimb::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57662
 * Address: 0x002fb301  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57662
 * Status: analysis listing
 */

002fb300 <_ZN14ScriptCommands15ActorStartClimb6createEP6Script>:
  2fb300:	b570      	push	{r4, r5, r6, lr}
  2fb302:	4b08      	ldr	r3, [pc, #32]	(2fb324 <_ZN14ScriptCommands15ActorStartClimb6createEP6Script+0x24>)
  2fb304:	4908      	ldr	r1, [pc, #32]	(2fb328 <_ZN14ScriptCommands15ActorStartClimb6createEP6Script+0x28>)
  2fb306:	1c05      	adds	r5, r0, #0
  2fb308:	447b      	add	r3, pc
  2fb30a:	1859      	adds	r1, r3, r1
  2fb30c:	4a07      	ldr	r2, [pc, #28]	(2fb32c <_ZN14ScriptCommands15ActorStartClimb6createEP6Script+0x2c>)
  2fb30e:	2018      	movs	r0, #24
  2fb310:	2301      	movs	r3, #1
  2fb312:	f786 f905 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb316:	1c29      	adds	r1, r5, #0
  2fb318:	1c04      	adds	r4, r0, #0
  2fb31a:	f7ed f8d9 	bl	2e84d0 <_ZN14ScriptCommands15ActorStartClimbC1EP6Script>
  2fb31e:	1c20      	adds	r0, r4, #0
  2fb320:	bd70      	pop	{r4, r5, r6, pc}
  2fb322:	46c0      	nop			(mov r8, r8)
  2fb324:	0037887c 	.word	0x0037887c
  2fb328:	fff48c28 	.word	0xfff48c28
  2fb32c:	000001db 	.word	0x000001db
