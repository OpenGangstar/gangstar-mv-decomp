/* _ZN13ScriptCommandIN4Data11ActorFollowEED0Ev
 * ScriptCommand<Data::ActorFollow>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55727
 * Address: 0x002f4965  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55727
 * Status: analysis listing
 */

002f4964 <_ZN13ScriptCommandIN4Data11ActorFollowEED0Ev>:
  2f4964:	b510      	push	{r4, lr}
  2f4966:	4b09      	ldr	r3, [pc, #36]	(2f498c <_ZN13ScriptCommandIN4Data11ActorFollowEED0Ev+0x28>)
  2f4968:	4a09      	ldr	r2, [pc, #36]	(2f4990 <_ZN13ScriptCommandIN4Data11ActorFollowEED0Ev+0x2c>)
  2f496a:	1c04      	adds	r4, r0, #0
  2f496c:	447b      	add	r3, pc
  2f496e:	589a      	ldr	r2, [r3, r2]
  2f4970:	1c13      	adds	r3, r2, #0
  2f4972:	3308      	adds	r3, #8
  2f4974:	323c      	adds	r2, #60
  2f4976:	6003      	str	r3, [r0, #0]
  2f4978:	6082      	str	r2, [r0, #8]
  2f497a:	3008      	adds	r0, #8
  2f497c:	f7f8 fc4a 	bl	2ed214 <_ZN4Data11ActorFollowD2Ev>
  2f4980:	1c20      	adds	r0, r4, #0
  2f4982:	f78c fd4f 	bl	281424 <_ZdlPv>
  2f4986:	1c20      	adds	r0, r4, #0
  2f4988:	bd10      	pop	{r4, pc}
  2f498a:	46c0      	nop			(mov r8, r8)
  2f498c:	0037f218 	.word	0x0037f218
  2f4990:	00000e00 	.word	0x00000e00
