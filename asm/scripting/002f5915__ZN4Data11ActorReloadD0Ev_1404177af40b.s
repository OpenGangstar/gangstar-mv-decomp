/* _ZN4Data11ActorReloadD0Ev
 * Data::ActorReload::~ActorReload()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47682
 * Address: 0x002f5915  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReload
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47682
 * Status: analysis listing
 */

002f5914 <_ZN4Data11ActorReloadD0Ev>:
  2f5914:	b510      	push	{r4, lr}
  2f5916:	4b08      	ldr	r3, [pc, #32]	(2f5938 <_ZN4Data11ActorReloadD0Ev+0x24>)
  2f5918:	4a08      	ldr	r2, [pc, #32]	(2f593c <_ZN4Data11ActorReloadD0Ev+0x28>)
  2f591a:	1c04      	adds	r4, r0, #0
  2f591c:	447b      	add	r3, pc
  2f591e:	589a      	ldr	r2, [r3, r2]
  2f5920:	3208      	adds	r2, #8
  2f5922:	6002      	str	r2, [r0, #0]
  2f5924:	68c0      	ldr	r0, [r0, #12]
  2f5926:	2800      	cmp	r0, #0
  2f5928:	d001      	beq.n	2f592e <_ZN4Data11ActorReloadD0Ev+0x1a>
  2f592a:	f78b fd75 	bl	281418 <_ZdaPv>
  2f592e:	1c20      	adds	r0, r4, #0
  2f5930:	f78b fd78 	bl	281424 <_ZdlPv>
  2f5934:	1c20      	adds	r0, r4, #0
  2f5936:	bd10      	pop	{r4, pc}
  2f5938:	0037e268 	.word	0x0037e268
  2f593c:	00002780 	.word	0x00002780
