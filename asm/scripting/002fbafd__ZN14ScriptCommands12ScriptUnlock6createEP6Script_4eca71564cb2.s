/* _ZN14ScriptCommands12ScriptUnlock6createEP6Script
 * ScriptCommands::ScriptUnlock::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70686
 * Address: 0x002fbafd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70686
 * Status: analysis listing
 */

002fbafc <_ZN14ScriptCommands12ScriptUnlock6createEP6Script>:
  2fbafc:	b570      	push	{r4, r5, r6, lr}
  2fbafe:	4b08      	ldr	r3, [pc, #32]	(2fbb20 <_ZN14ScriptCommands12ScriptUnlock6createEP6Script+0x24>)
  2fbb00:	4908      	ldr	r1, [pc, #32]	(2fbb24 <_ZN14ScriptCommands12ScriptUnlock6createEP6Script+0x28>)
  2fbb02:	1c05      	adds	r5, r0, #0
  2fbb04:	447b      	add	r3, pc
  2fbb06:	1859      	adds	r1, r3, r1
  2fbb08:	4a07      	ldr	r2, [pc, #28]	(2fbb28 <_ZN14ScriptCommands12ScriptUnlock6createEP6Script+0x2c>)
  2fbb0a:	2014      	movs	r0, #20
  2fbb0c:	2301      	movs	r3, #1
  2fbb0e:	f785 fd07 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbb12:	1c29      	adds	r1, r5, #0
  2fbb14:	1c04      	adds	r4, r0, #0
  2fbb16:	f7ee fe6f 	bl	2ea7f8 <_ZN14ScriptCommands12ScriptUnlockC1EP6Script>
  2fbb1a:	1c20      	adds	r0, r4, #0
  2fbb1c:	bd70      	pop	{r4, r5, r6, pc}
  2fbb1e:	46c0      	nop			(mov r8, r8)
  2fbb20:	00378080 	.word	0x00378080
  2fbb24:	fff48c28 	.word	0xfff48c28
  2fbb28:	00001033 	.word	0x00001033
