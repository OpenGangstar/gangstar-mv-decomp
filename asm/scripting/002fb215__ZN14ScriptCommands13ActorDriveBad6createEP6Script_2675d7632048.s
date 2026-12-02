/* _ZN14ScriptCommands13ActorDriveBad6createEP6Script
 * ScriptCommands::ActorDriveBad::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55279
 * Address: 0x002fb215  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55279
 * Status: analysis listing
 */

002fb214 <_ZN14ScriptCommands13ActorDriveBad6createEP6Script>:
  2fb214:	b570      	push	{r4, r5, r6, lr}
  2fb216:	4b08      	ldr	r3, [pc, #32]	(2fb238 <_ZN14ScriptCommands13ActorDriveBad6createEP6Script+0x24>)
  2fb218:	4908      	ldr	r1, [pc, #32]	(2fb23c <_ZN14ScriptCommands13ActorDriveBad6createEP6Script+0x28>)
  2fb21a:	1c05      	adds	r5, r0, #0
  2fb21c:	447b      	add	r3, pc
  2fb21e:	1859      	adds	r1, r3, r1
  2fb220:	4a07      	ldr	r2, [pc, #28]	(2fb240 <_ZN14ScriptCommands13ActorDriveBad6createEP6Script+0x2c>)
  2fb222:	2030      	movs	r0, #48
  2fb224:	2301      	movs	r3, #1
  2fb226:	f786 f97b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb22a:	1c29      	adds	r1, r5, #0
  2fb22c:	1c04      	adds	r4, r0, #0
  2fb22e:	f7ed fa03 	bl	2e8638 <_ZN14ScriptCommands13ActorDriveBadC1EP6Script>
  2fb232:	1c20      	adds	r0, r4, #0
  2fb234:	bd70      	pop	{r4, r5, r6, pc}
  2fb236:	46c0      	nop			(mov r8, r8)
  2fb238:	00378968 	.word	0x00378968
  2fb23c:	fff48c28 	.word	0xfff48c28
  2fb240:	0000028a 	.word	0x0000028a
