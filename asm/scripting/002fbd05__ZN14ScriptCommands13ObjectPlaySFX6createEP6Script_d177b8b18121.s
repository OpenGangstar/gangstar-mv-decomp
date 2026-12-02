/* _ZN14ScriptCommands13ObjectPlaySFX6createEP6Script
 * ScriptCommands::ObjectPlaySFX::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65472
 * Address: 0x002fbd05  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65472
 * Status: analysis listing
 */

002fbd04 <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script>:
  2fbd04:	b570      	push	{r4, r5, r6, lr}
  2fbd06:	4b08      	ldr	r3, [pc, #32]	(2fbd28 <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script+0x24>)
  2fbd08:	4908      	ldr	r1, [pc, #32]	(2fbd2c <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script+0x28>)
  2fbd0a:	1c05      	adds	r5, r0, #0
  2fbd0c:	447b      	add	r3, pc
  2fbd0e:	1859      	adds	r1, r3, r1
  2fbd10:	4a07      	ldr	r2, [pc, #28]	(2fbd30 <_ZN14ScriptCommands13ObjectPlaySFX6createEP6Script+0x2c>)
  2fbd12:	201c      	movs	r0, #28
  2fbd14:	2301      	movs	r3, #1
  2fbd16:	f785 fc03 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbd1a:	1c29      	adds	r1, r5, #0
  2fbd1c:	1c04      	adds	r4, r0, #0
  2fbd1e:	f7ee fbdf 	bl	2ea4e0 <_ZN14ScriptCommands13ObjectPlaySFXC1EP6Script>
  2fbd22:	1c20      	adds	r0, r4, #0
  2fbd24:	bd70      	pop	{r4, r5, r6, pc}
  2fbd26:	46c0      	nop			(mov r8, r8)
  2fbd28:	00377e78 	.word	0x00377e78
  2fbd2c:	fff48c28 	.word	0xfff48c28
  2fbd30:	00000f35 	.word	0x00000f35
