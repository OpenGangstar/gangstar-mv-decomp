/* _ZN14ScriptCommands13ObjectDisable6createEP6Script
 * ScriptCommands::ObjectDisable::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53866
 * Address: 0x002fbfd1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53866
 * Status: analysis listing
 */

002fbfd0 <_ZN14ScriptCommands13ObjectDisable6createEP6Script>:
  2fbfd0:	b570      	push	{r4, r5, r6, lr}
  2fbfd2:	4b08      	ldr	r3, [pc, #32]	(2fbff4 <_ZN14ScriptCommands13ObjectDisable6createEP6Script+0x24>)
  2fbfd4:	4908      	ldr	r1, [pc, #32]	(2fbff8 <_ZN14ScriptCommands13ObjectDisable6createEP6Script+0x28>)
  2fbfd6:	1c05      	adds	r5, r0, #0
  2fbfd8:	447b      	add	r3, pc
  2fbfda:	1859      	adds	r1, r3, r1
  2fbfdc:	4a07      	ldr	r2, [pc, #28]	(2fbffc <_ZN14ScriptCommands13ObjectDisable6createEP6Script+0x2c>)
  2fbfde:	2018      	movs	r0, #24
  2fbfe0:	2301      	movs	r3, #1
  2fbfe2:	f785 fa9d 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbfe6:	1c29      	adds	r1, r5, #0
  2fbfe8:	1c04      	adds	r4, r0, #0
  2fbfea:	f7ee f853 	bl	2ea094 <_ZN14ScriptCommands13ObjectDisableC1EP6Script>
  2fbfee:	1c20      	adds	r0, r4, #0
  2fbff0:	bd70      	pop	{r4, r5, r6, pc}
  2fbff2:	46c0      	nop			(mov r8, r8)
  2fbff4:	00377bac 	.word	0x00377bac
  2fbff8:	fff48c28 	.word	0xfff48c28
  2fbffc:	00000d1f 	.word	0x00000d1f
