/* _ZN14ScriptCommands8GameSave5setupEv
 * ScriptCommands::GameSave::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64398
 * Address: 0x002f36dd  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64398
 * Status: analysis listing
 */

002f36dc <_ZN14ScriptCommands8GameSave5setupEv>:
  2f36dc:	b530      	push	{r4, r5, lr}
  2f36de:	b083      	sub	sp, #12
  2f36e0:	1c05      	adds	r5, r0, #0
  2f36e2:	4668      	mov	r0, sp
  2f36e4:	f7d8 fbb0 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2f36e8:	686d      	ldr	r5, [r5, #4]
  2f36ea:	f7da fb35 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f36ee:	1c29      	adds	r1, r5, #0
  2f36f0:	6842      	ldr	r2, [r0, #4]
  2f36f2:	4668      	mov	r0, sp
  2f36f4:	f7d7 fdea 	bl	2cb2cc <_ZN8SaveGame12MiniSaveSaveEP6ScriptP7Mission>
  2f36f8:	4668      	mov	r0, sp
  2f36fa:	f7d8 fb7b 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2f36fe:	b003      	add	sp, #12
  2f3700:	bd30      	pop	{r4, r5, pc}
