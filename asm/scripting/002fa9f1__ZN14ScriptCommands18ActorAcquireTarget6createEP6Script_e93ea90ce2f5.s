/* _ZN14ScriptCommands18ActorAcquireTarget6createEP6Script
 * ScriptCommands::ActorAcquireTarget::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67065
 * Address: 0x002fa9f1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67065
 * Status: analysis listing
 */

002fa9f0 <_ZN14ScriptCommands18ActorAcquireTarget6createEP6Script>:
  2fa9f0:	b570      	push	{r4, r5, r6, lr}
  2fa9f2:	4b08      	ldr	r3, [pc, #32]	(2faa14 <_ZN14ScriptCommands18ActorAcquireTarget6createEP6Script+0x24>)
  2fa9f4:	4908      	ldr	r1, [pc, #32]	(2faa18 <_ZN14ScriptCommands18ActorAcquireTarget6createEP6Script+0x28>)
  2fa9f6:	22f3      	movs	r2, #243
  2fa9f8:	447b      	add	r3, pc
  2fa9fa:	1c05      	adds	r5, r0, #0
  2fa9fc:	1859      	adds	r1, r3, r1
  2fa9fe:	00d2      	lsls	r2, r2, #3
  2faa00:	2018      	movs	r0, #24
  2faa02:	2301      	movs	r3, #1
  2faa04:	f786 fd8c 	bl	281520 <_Z11CustomAllocjPKcii>
  2faa08:	1c29      	adds	r1, r5, #0
  2faa0a:	1c04      	adds	r4, r0, #0
  2faa0c:	f7ee fca2 	bl	2e9354 <_ZN14ScriptCommands18ActorAcquireTargetC1EP6Script>
  2faa10:	1c20      	adds	r0, r4, #0
  2faa12:	bd70      	pop	{r4, r5, r6, pc}
  2faa14:	0037918c 	.word	0x0037918c
  2faa18:	fff48c28 	.word	0xfff48c28
