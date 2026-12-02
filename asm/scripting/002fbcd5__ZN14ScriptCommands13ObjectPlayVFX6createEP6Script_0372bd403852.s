/* _ZN14ScriptCommands13ObjectPlayVFX6createEP6Script
 * ScriptCommands::ObjectPlayVFX::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61119
 * Address: 0x002fbcd5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61119
 * Status: analysis listing
 */

002fbcd4 <_ZN14ScriptCommands13ObjectPlayVFX6createEP6Script>:
  2fbcd4:	b570      	push	{r4, r5, r6, lr}
  2fbcd6:	4b08      	ldr	r3, [pc, #32]	(2fbcf8 <_ZN14ScriptCommands13ObjectPlayVFX6createEP6Script+0x24>)
  2fbcd8:	4908      	ldr	r1, [pc, #32]	(2fbcfc <_ZN14ScriptCommands13ObjectPlayVFX6createEP6Script+0x28>)
  2fbcda:	1c05      	adds	r5, r0, #0
  2fbcdc:	447b      	add	r3, pc
  2fbcde:	1859      	adds	r1, r3, r1
  2fbce0:	4a07      	ldr	r2, [pc, #28]	(2fbd00 <_ZN14ScriptCommands13ObjectPlayVFX6createEP6Script+0x2c>)
  2fbce2:	201c      	movs	r0, #28
  2fbce4:	2301      	movs	r3, #1
  2fbce6:	f785 fc1b 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbcea:	1c29      	adds	r1, r5, #0
  2fbcec:	1c04      	adds	r4, r0, #0
  2fbcee:	f7ee fc1b 	bl	2ea528 <_ZN14ScriptCommands13ObjectPlayVFXC1EP6Script>
  2fbcf2:	1c20      	adds	r0, r4, #0
  2fbcf4:	bd70      	pop	{r4, r5, r6, pc}
  2fbcf6:	46c0      	nop			(mov r8, r8)
  2fbcf8:	00377ea8 	.word	0x00377ea8
  2fbcfc:	fff48c28 	.word	0xfff48c28
  2fbd00:	00000f44 	.word	0x00000f44
