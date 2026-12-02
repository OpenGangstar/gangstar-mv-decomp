/* _ZN14ScriptCommands13ActorShutdown6createEP6Script
 * ScriptCommands::ActorShutdown::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62556
 * Address: 0x002fae8d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62556
 * Status: analysis listing
 */

002fae8c <_ZN14ScriptCommands13ActorShutdown6createEP6Script>:
  2fae8c:	b570      	push	{r4, r5, r6, lr}
  2fae8e:	4b08      	ldr	r3, [pc, #32]	(2faeb0 <_ZN14ScriptCommands13ActorShutdown6createEP6Script+0x24>)
  2fae90:	4908      	ldr	r1, [pc, #32]	(2faeb4 <_ZN14ScriptCommands13ActorShutdown6createEP6Script+0x28>)
  2fae92:	22a5      	movs	r2, #165
  2fae94:	447b      	add	r3, pc
  2fae96:	1c05      	adds	r5, r0, #0
  2fae98:	1859      	adds	r1, r3, r1
  2fae9a:	00d2      	lsls	r2, r2, #3
  2fae9c:	2018      	movs	r0, #24
  2fae9e:	2301      	movs	r3, #1
  2faea0:	f786 fb3e 	bl	281520 <_Z11CustomAllocjPKcii>
  2faea4:	1c29      	adds	r1, r5, #0
  2faea6:	1c04      	adds	r4, r0, #0
  2faea8:	f7ed fea6 	bl	2e8bf8 <_ZN14ScriptCommands13ActorShutdownC1EP6Script>
  2faeac:	1c20      	adds	r0, r4, #0
  2faeae:	bd70      	pop	{r4, r5, r6, pc}
  2faeb0:	00378cf0 	.word	0x00378cf0
  2faeb4:	fff48c28 	.word	0xfff48c28
