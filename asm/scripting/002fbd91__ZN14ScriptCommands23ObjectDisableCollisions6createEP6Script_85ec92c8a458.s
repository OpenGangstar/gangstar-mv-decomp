/* _ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script
 * ScriptCommands::ObjectDisableCollisions::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61047
 * Address: 0x002fbd91  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61047
 * Status: analysis listing
 */

002fbd90 <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script>:
  2fbd90:	b570      	push	{r4, r5, r6, lr}
  2fbd92:	4b08      	ldr	r3, [pc, #32]	(2fbdb4 <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script+0x24>)
  2fbd94:	4908      	ldr	r1, [pc, #32]	(2fbdb8 <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script+0x28>)
  2fbd96:	1c05      	adds	r5, r0, #0
  2fbd98:	447b      	add	r3, pc
  2fbd9a:	1859      	adds	r1, r3, r1
  2fbd9c:	4a07      	ldr	r2, [pc, #28]	(2fbdbc <_ZN14ScriptCommands23ObjectDisableCollisions6createEP6Script+0x2c>)
  2fbd9e:	2018      	movs	r0, #24
  2fbda0:	2301      	movs	r3, #1
  2fbda2:	f785 fbbd 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbda6:	1c29      	adds	r1, r5, #0
  2fbda8:	1c04      	adds	r4, r0, #0
  2fbdaa:	f7ee fb2d 	bl	2ea408 <_ZN14ScriptCommands23ObjectDisableCollisionsC1EP6Script>
  2fbdae:	1c20      	adds	r0, r4, #0
  2fbdb0:	bd70      	pop	{r4, r5, r6, pc}
  2fbdb2:	46c0      	nop			(mov r8, r8)
  2fbdb4:	00377dec 	.word	0x00377dec
  2fbdb8:	fff48c28 	.word	0xfff48c28
  2fbdbc:	00000ece 	.word	0x00000ece
