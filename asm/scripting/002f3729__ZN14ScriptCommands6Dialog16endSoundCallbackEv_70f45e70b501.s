/* _ZN14ScriptCommands6Dialog16endSoundCallbackEv
 * ScriptCommands::Dialog::endSoundCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71615
 * Address: 0x002f3729  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71615
 * Status: analysis listing
 */

002f3728 <_ZN14ScriptCommands6Dialog16endSoundCallbackEv>:
  2f3728:	b510      	push	{r4, lr}
  2f372a:	f015 fb2d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f372e:	f013 fb3f 	bl	306db0 <_ZNK13ScriptManager16getCurrentDialogEv>
  2f3732:	1c04      	adds	r4, r0, #0
  2f3734:	6c00      	ldr	r0, [r0, #64]
  2f3736:	4240      	negs	r0, r0
  2f3738:	f78b eb2a 	blx	27ed90 <_stack+0x1fed90>
  2f373c:	4905      	ldr	r1, [pc, #20]	(2f3754 <_ZN14ScriptCommands6Dialog16endSoundCallbackEv+0x2c>)
  2f373e:	f78b ed26 	blx	27f18c <_stack+0x1ff18c>
  2f3742:	f78b e928 	blx	27e994 <_stack+0x1fe994>
  2f3746:	1c01      	adds	r1, r0, #0
  2f3748:	6420      	str	r0, [r4, #64]
  2f374a:	1c20      	adds	r0, r4, #0
  2f374c:	f7f6 fb10 	bl	2e9d70 <_ZN14ScriptCommands6Dialog14soundCompletedEi>
  2f3750:	bd10      	pop	{r4, pc}
  2f3752:	46c0      	nop			(mov r8, r8)
  2f3754:	3dcccccd 	.word	0x3dcccccd
