/* _ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev
 * ScriptCommand<Data::ActorGetOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63922
 * Address: 0x002ec8f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63922
 * Status: analysis listing
 */

002ec8f8 <_ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev>:
  2ec8f8:	b510      	push	{r4, lr}
  2ec8fa:	4b09      	ldr	r3, [pc, #36]	(2ec920 <_ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev+0x28>)
  2ec8fc:	4a09      	ldr	r2, [pc, #36]	(2ec924 <_ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev+0x2c>)
  2ec8fe:	1c04      	adds	r4, r0, #0
  2ec900:	447b      	add	r3, pc
  2ec902:	589a      	ldr	r2, [r3, r2]
  2ec904:	3208      	adds	r2, #8
  2ec906:	6002      	str	r2, [r0, #0]
  2ec908:	4a07      	ldr	r2, [pc, #28]	(2ec928 <_ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev+0x30>)
  2ec90a:	589a      	ldr	r2, [r3, r2]
  2ec90c:	3208      	adds	r2, #8
  2ec90e:	6082      	str	r2, [r0, #8]
  2ec910:	6980      	ldr	r0, [r0, #24]
  2ec912:	2800      	cmp	r0, #0
  2ec914:	d001      	beq.n	2ec91a <_ZN13ScriptCommandIN4Data11ActorGetOutEED1Ev+0x22>
  2ec916:	f794 fd7f 	bl	281418 <_ZdaPv>
  2ec91a:	1c20      	adds	r0, r4, #0
  2ec91c:	bd10      	pop	{r4, pc}
  2ec91e:	46c0      	nop			(mov r8, r8)
  2ec920:	00387284 	.word	0x00387284
  2ec924:	00001098 	.word	0x00001098
  2ec928:	00001ffc 	.word	0x00001ffc
