/* _ZN14ScriptCommands11ActorGetOut6createEP6Script
 * ScriptCommands::ActorGetOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48172
 * Address: 0x002fb245  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48172
 * Status: analysis listing
 */

002fb244 <_ZN14ScriptCommands11ActorGetOut6createEP6Script>:
  2fb244:	b570      	push	{r4, r5, r6, lr}
  2fb246:	4b08      	ldr	r3, [pc, #32]	(2fb268 <_ZN14ScriptCommands11ActorGetOut6createEP6Script+0x24>)
  2fb248:	4908      	ldr	r1, [pc, #32]	(2fb26c <_ZN14ScriptCommands11ActorGetOut6createEP6Script+0x28>)
  2fb24a:	1c05      	adds	r5, r0, #0
  2fb24c:	447b      	add	r3, pc
  2fb24e:	1859      	adds	r1, r3, r1
  2fb250:	4a07      	ldr	r2, [pc, #28]	(2fb270 <_ZN14ScriptCommands11ActorGetOut6createEP6Script+0x2c>)
  2fb252:	201c      	movs	r0, #28
  2fb254:	2301      	movs	r3, #1
  2fb256:	f786 f963 	bl	281520 <_Z11CustomAllocjPKcii>
  2fb25a:	1c29      	adds	r1, r5, #0
  2fb25c:	1c04      	adds	r4, r0, #0
  2fb25e:	f7ed f9c7 	bl	2e85f0 <_ZN14ScriptCommands11ActorGetOutC1EP6Script>
  2fb262:	1c20      	adds	r0, r4, #0
  2fb264:	bd70      	pop	{r4, r5, r6, pc}
  2fb266:	46c0      	nop			(mov r8, r8)
  2fb268:	00378938 	.word	0x00378938
  2fb26c:	fff48c28 	.word	0xfff48c28
  2fb270:	0000024f 	.word	0x0000024f
