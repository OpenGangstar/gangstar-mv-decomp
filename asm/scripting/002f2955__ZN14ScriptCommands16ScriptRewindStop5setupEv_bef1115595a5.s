/* _ZN14ScriptCommands16ScriptRewindStop5setupEv
 * ScriptCommands::ScriptRewindStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72142
 * Address: 0x002f2955  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72142
 * Status: analysis listing
 */

002f2954 <_ZN14ScriptCommands16ScriptRewindStop5setupEv>:
  2f2954:	b510      	push	{r4, lr}
  2f2956:	b082      	sub	sp, #8
  2f2958:	f7db f9fe 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f295c:	6840      	ldr	r0, [r0, #4]
  2f295e:	f7f2 f9f7 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  2f2962:	2804      	cmp	r0, #4
  2f2964:	d00a      	beq.n	2f297c <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x28>
  2f2966:	4668      	mov	r0, sp
  2f2968:	f7d9 fa6e 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2f296c:	4668      	mov	r0, sp
  2f296e:	f7d8 fc97 	bl	2cb2a0 <_ZNK8SaveGame14MiniSaveExistsEv>
  2f2972:	2800      	cmp	r0, #0
  2f2974:	d104      	bne.n	2f2980 <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x2c>
  2f2976:	4668      	mov	r0, sp
  2f2978:	f7d9 fa3c 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2f297c:	b002      	add	sp, #8
  2f297e:	bd10      	pop	{r4, pc}
  2f2980:	4668      	mov	r0, sp
  2f2982:	f7d8 fe65 	bl	2cb650 <_ZN8SaveGame12MiniSaveLoadEv>
  2f2986:	e7f6      	b.n	2f2976 <_ZN14ScriptCommands16ScriptRewindStop5setupEv+0x22>
