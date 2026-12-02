/* _ZN14ScriptCommands12ObjectEnable6createEP6Script
 * ScriptCommands::ObjectEnable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50170
 * Address: 0x002fbfa1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50170
 * Status: analysis listing
 */

002fbfa0 <_ZN14ScriptCommands12ObjectEnable6createEP6Script>:
  2fbfa0:	b570      	push	{r4, r5, r6, lr}
  2fbfa2:	4b08      	ldr	r3, [pc, #32]	(2fbfc4 <_ZN14ScriptCommands12ObjectEnable6createEP6Script+0x24>)
  2fbfa4:	4908      	ldr	r1, [pc, #32]	(2fbfc8 <_ZN14ScriptCommands12ObjectEnable6createEP6Script+0x28>)
  2fbfa6:	1c05      	adds	r5, r0, #0
  2fbfa8:	447b      	add	r3, pc
  2fbfaa:	1859      	adds	r1, r3, r1
  2fbfac:	4a07      	ldr	r2, [pc, #28]	(2fbfcc <_ZN14ScriptCommands12ObjectEnable6createEP6Script+0x2c>)
  2fbfae:	2024      	movs	r0, #36
  2fbfb0:	2301      	movs	r3, #1
  2fbfb2:	f785 fab5 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbfb6:	1c29      	adds	r1, r5, #0
  2fbfb8:	1c04      	adds	r4, r0, #0
  2fbfba:	f7ee f88f 	bl	2ea0dc <_ZN14ScriptCommands12ObjectEnableC1EP6Script>
  2fbfbe:	1c20      	adds	r0, r4, #0
  2fbfc0:	bd70      	pop	{r4, r5, r6, pc}
  2fbfc2:	46c0      	nop			(mov r8, r8)
  2fbfc4:	00377bdc 	.word	0x00377bdc
  2fbfc8:	fff48c28 	.word	0xfff48c28
  2fbfcc:	00000d35 	.word	0x00000d35
