/* _ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script
 * ScriptCommands::ObjectEnableCollisions::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56069
 * Address: 0x002fbdc1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56069
 * Status: analysis listing
 */

002fbdc0 <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script>:
  2fbdc0:	b570      	push	{r4, r5, r6, lr}
  2fbdc2:	4b08      	ldr	r3, [pc, #32]	(2fbde4 <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script+0x24>)
  2fbdc4:	4908      	ldr	r1, [pc, #32]	(2fbde8 <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script+0x28>)
  2fbdc6:	1c05      	adds	r5, r0, #0
  2fbdc8:	447b      	add	r3, pc
  2fbdca:	1859      	adds	r1, r3, r1
  2fbdcc:	4a07      	ldr	r2, [pc, #28]	(2fbdec <_ZN14ScriptCommands22ObjectEnableCollisions6createEP6Script+0x2c>)
  2fbdce:	2018      	movs	r0, #24
  2fbdd0:	2301      	movs	r3, #1
  2fbdd2:	f785 fba5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbdd6:	1c29      	adds	r1, r5, #0
  2fbdd8:	1c04      	adds	r4, r0, #0
  2fbdda:	f7ee faf1 	bl	2ea3c0 <_ZN14ScriptCommands22ObjectEnableCollisionsC1EP6Script>
  2fbdde:	1c20      	adds	r0, r4, #0
  2fbde0:	bd70      	pop	{r4, r5, r6, pc}
  2fbde2:	46c0      	nop			(mov r8, r8)
  2fbde4:	00377dbc 	.word	0x00377dbc
  2fbde8:	fff48c28 	.word	0xfff48c28
  2fbdec:	00000ebb 	.word	0x00000ebb
