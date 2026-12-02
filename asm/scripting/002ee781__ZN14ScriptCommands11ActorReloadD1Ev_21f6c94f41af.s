/* _ZN14ScriptCommands11ActorReloadD1Ev
 * ScriptCommands::ActorReload::~ActorReload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69285
 * Address: 0x002ee781  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69285
 * Status: analysis listing
 */

002ee780 <_ZN14ScriptCommands11ActorReloadD1Ev>:
  2ee780:	b510      	push	{r4, lr}
  2ee782:	4b09      	ldr	r3, [pc, #36]	(2ee7a8 <_ZN14ScriptCommands11ActorReloadD1Ev+0x28>)
  2ee784:	4a09      	ldr	r2, [pc, #36]	(2ee7ac <_ZN14ScriptCommands11ActorReloadD1Ev+0x2c>)
  2ee786:	1c04      	adds	r4, r0, #0
  2ee788:	447b      	add	r3, pc
  2ee78a:	589a      	ldr	r2, [r3, r2]
  2ee78c:	3208      	adds	r2, #8
  2ee78e:	6002      	str	r2, [r0, #0]
  2ee790:	4a07      	ldr	r2, [pc, #28]	(2ee7b0 <_ZN14ScriptCommands11ActorReloadD1Ev+0x30>)
  2ee792:	589a      	ldr	r2, [r3, r2]
  2ee794:	3208      	adds	r2, #8
  2ee796:	6082      	str	r2, [r0, #8]
  2ee798:	6940      	ldr	r0, [r0, #20]
  2ee79a:	2800      	cmp	r0, #0
  2ee79c:	d001      	beq.n	2ee7a2 <_ZN14ScriptCommands11ActorReloadD1Ev+0x22>
  2ee79e:	f792 fe3b 	bl	281418 <_ZdaPv>
  2ee7a2:	1c20      	adds	r0, r4, #0
  2ee7a4:	bd10      	pop	{r4, pc}
  2ee7a6:	46c0      	nop			(mov r8, r8)
  2ee7a8:	003853fc 	.word	0x003853fc
  2ee7ac:	00001af0 	.word	0x00001af0
  2ee7b0:	00002780 	.word	0x00002780
