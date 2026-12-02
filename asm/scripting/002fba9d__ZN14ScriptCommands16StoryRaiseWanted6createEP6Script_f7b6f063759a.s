/* _ZN14ScriptCommands16StoryRaiseWanted6createEP6Script
 * ScriptCommands::StoryRaiseWanted::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56684
 * Address: 0x002fba9d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56684
 * Status: analysis listing
 */

002fba9c <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script>:
  2fba9c:	b570      	push	{r4, r5, r6, lr}
  2fba9e:	4b08      	ldr	r3, [pc, #32]	(2fbac0 <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script+0x24>)
  2fbaa0:	4908      	ldr	r1, [pc, #32]	(2fbac4 <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script+0x28>)
  2fbaa2:	1c05      	adds	r5, r0, #0
  2fbaa4:	447b      	add	r3, pc
  2fbaa6:	1859      	adds	r1, r3, r1
  2fbaa8:	4a07      	ldr	r2, [pc, #28]	(2fbac8 <_ZN14ScriptCommands16StoryRaiseWanted6createEP6Script+0x2c>)
  2fbaaa:	2014      	movs	r0, #20
  2fbaac:	2301      	movs	r3, #1
  2fbaae:	f785 fd37 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbab2:	1c29      	adds	r1, r5, #0
  2fbab4:	1c04      	adds	r4, r0, #0
  2fbab6:	f7ee fee7 	bl	2ea888 <_ZN14ScriptCommands16StoryRaiseWantedC1EP6Script>
  2fbaba:	1c20      	adds	r0, r4, #0
  2fbabc:	bd70      	pop	{r4, r5, r6, pc}
  2fbabe:	46c0      	nop			(mov r8, r8)
  2fbac0:	003780e0 	.word	0x003780e0
  2fbac4:	fff48c28 	.word	0xfff48c28
  2fbac8:	0000104e 	.word	0x0000104e
