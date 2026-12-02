/* _ZN4Data15ActorRepositionD0Ev
 * Data::ActorReposition::~ActorReposition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69530
 * Address: 0x002f596d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReposition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69530
 * Status: analysis listing
 */

002f596c <_ZN4Data15ActorRepositionD0Ev>:
  2f596c:	b510      	push	{r4, lr}
  2f596e:	4b08      	ldr	r3, [pc, #32]	(2f5990 <_ZN4Data15ActorRepositionD0Ev+0x24>)
  2f5970:	4a08      	ldr	r2, [pc, #32]	(2f5994 <_ZN4Data15ActorRepositionD0Ev+0x28>)
  2f5972:	1c04      	adds	r4, r0, #0
  2f5974:	447b      	add	r3, pc
  2f5976:	589a      	ldr	r2, [r3, r2]
  2f5978:	3208      	adds	r2, #8
  2f597a:	6002      	str	r2, [r0, #0]
  2f597c:	68c0      	ldr	r0, [r0, #12]
  2f597e:	2800      	cmp	r0, #0
  2f5980:	d001      	beq.n	2f5986 <_ZN4Data15ActorRepositionD0Ev+0x1a>
  2f5982:	f78b fd49 	bl	281418 <_ZdaPv>
  2f5986:	1c20      	adds	r0, r4, #0
  2f5988:	f78b fd4c 	bl	281424 <_ZdlPv>
  2f598c:	1c20      	adds	r0, r4, #0
  2f598e:	bd10      	pop	{r4, pc}
  2f5990:	0037e210 	.word	0x0037e210
  2f5994:	000035b8 	.word	0x000035b8
