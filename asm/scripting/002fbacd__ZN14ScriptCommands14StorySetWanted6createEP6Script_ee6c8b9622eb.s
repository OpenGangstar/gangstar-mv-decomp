/* _ZN14ScriptCommands14StorySetWanted6createEP6Script
 * ScriptCommands::StorySetWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63070
 * Address: 0x002fbacd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63070
 * Status: analysis listing
 */

002fbacc <_ZN14ScriptCommands14StorySetWanted6createEP6Script>:
  2fbacc:	b570      	push	{r4, r5, r6, lr}
  2fbace:	4b08      	ldr	r3, [pc, #32]	(2fbaf0 <_ZN14ScriptCommands14StorySetWanted6createEP6Script+0x24>)
  2fbad0:	4908      	ldr	r1, [pc, #32]	(2fbaf4 <_ZN14ScriptCommands14StorySetWanted6createEP6Script+0x28>)
  2fbad2:	1c05      	adds	r5, r0, #0
  2fbad4:	447b      	add	r3, pc
  2fbad6:	1859      	adds	r1, r3, r1
  2fbad8:	4a07      	ldr	r2, [pc, #28]	(2fbaf8 <_ZN14ScriptCommands14StorySetWanted6createEP6Script+0x2c>)
  2fbada:	2014      	movs	r0, #20
  2fbadc:	2301      	movs	r3, #1
  2fbade:	f785 fd1f 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbae2:	1c29      	adds	r1, r5, #0
  2fbae4:	1c04      	adds	r4, r0, #0
  2fbae6:	f7ee feab 	bl	2ea840 <_ZN14ScriptCommands14StorySetWantedC1EP6Script>
  2fbaea:	1c20      	adds	r0, r4, #0
  2fbaec:	bd70      	pop	{r4, r5, r6, pc}
  2fbaee:	46c0      	nop			(mov r8, r8)
  2fbaf0:	003780b0 	.word	0x003780b0
  2fbaf4:	fff48c28 	.word	0xfff48c28
  2fbaf8:	00001041 	.word	0x00001041
