/* _ZN14ScriptCommands12TutorialShow5setupEv
 * ScriptCommands::TutorialShow::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51805
 * Address: 0x002f1a79  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51805
 * Status: analysis listing
 */

002f1a78 <_ZN14ScriptCommands12TutorialShow5setupEv>:
  2f1a78:	b570      	push	{r4, r5, r6, lr}
  2f1a7a:	1c05      	adds	r5, r0, #0
  2f1a7c:	f7dc f96c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f1a80:	4c0f      	ldr	r4, [pc, #60]	(2f1ac0 <_ZN14ScriptCommands12TutorialShow5setupEv+0x48>)
  2f1a82:	6803      	ldr	r3, [r0, #0]
  2f1a84:	447c      	add	r4, pc
  2f1a86:	07da      	lsls	r2, r3, #31
  2f1a88:	d400      	bmi.n	2f1a8c <_ZN14ScriptCommands12TutorialShow5setupEv+0x14>
  2f1a8a:	bd70      	pop	{r4, r5, r6, pc}
  2f1a8c:	f064 fa26 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f1a90:	6969      	ldr	r1, [r5, #20]
  2f1a92:	692a      	ldr	r2, [r5, #16]
  2f1a94:	1c06      	adds	r6, r0, #0
  2f1a96:	f062 ff1f 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  2f1a9a:	490a      	ldr	r1, [pc, #40]	(2f1ac4 <_ZN14ScriptCommands12TutorialShow5setupEv+0x4c>)
  2f1a9c:	1c30      	adds	r0, r6, #0
  2f1a9e:	1861      	adds	r1, r4, r1
  2f1aa0:	f063 fc40 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  2f1aa4:	f067 f834 	bl	358b10 <_ZNK9MenuState8GetDepthEv>
  2f1aa8:	2800      	cmp	r0, #0
  2f1aaa:	d104      	bne.n	2f1ab6 <_ZN14ScriptCommands12TutorialShow5setupEv+0x3e>
  2f1aac:	f064 fa16 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f1ab0:	f063 fd14 	bl	3554dc <_ZN11MenuManager12showTutorialEv>
  2f1ab4:	e7e9      	b.n	2f1a8a <_ZN14ScriptCommands12TutorialShow5setupEv+0x12>
  2f1ab6:	1c30      	adds	r0, r6, #0
  2f1ab8:	2101      	movs	r1, #1
  2f1aba:	f063 fd21 	bl	355500 <_ZN11MenuManager6popAllEb>
  2f1abe:	e7f5      	b.n	2f1aac <_ZN14ScriptCommands12TutorialShow5setupEv+0x34>
  2f1ac0:	00382100 	.word	0x00382100
  2f1ac4:	fff44bd4 	.word	0xfff44bd4
