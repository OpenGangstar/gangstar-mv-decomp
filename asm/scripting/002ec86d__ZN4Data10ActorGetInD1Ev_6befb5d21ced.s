/* _ZN4Data10ActorGetInD1Ev
 * Data::ActorGetIn::~ActorGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54181
 * Address: 0x002ec86d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54181
 * Status: analysis listing
 */

002ec86c <_ZN4Data10ActorGetInD1Ev>:
  2ec86c:	b510      	push	{r4, lr}
  2ec86e:	4b09      	ldr	r3, [pc, #36]	(2ec894 <_ZN4Data10ActorGetInD1Ev+0x28>)
  2ec870:	4a09      	ldr	r2, [pc, #36]	(2ec898 <_ZN4Data10ActorGetInD1Ev+0x2c>)
  2ec872:	1c04      	adds	r4, r0, #0
  2ec874:	447b      	add	r3, pc
  2ec876:	589a      	ldr	r2, [r3, r2]
  2ec878:	3208      	adds	r2, #8
  2ec87a:	6002      	str	r2, [r0, #0]
  2ec87c:	6900      	ldr	r0, [r0, #16]
  2ec87e:	2800      	cmp	r0, #0
  2ec880:	d001      	beq.n	2ec886 <_ZN4Data10ActorGetInD1Ev+0x1a>
  2ec882:	f794 fdc9 	bl	281418 <_ZdaPv>
  2ec886:	69a0      	ldr	r0, [r4, #24]
  2ec888:	2800      	cmp	r0, #0
  2ec88a:	d001      	beq.n	2ec890 <_ZN4Data10ActorGetInD1Ev+0x24>
  2ec88c:	f794 fdc4 	bl	281418 <_ZdaPv>
  2ec890:	1c20      	adds	r0, r4, #0
  2ec892:	bd10      	pop	{r4, pc}
  2ec894:	00387310 	.word	0x00387310
  2ec898:	000009c8 	.word	0x000009c8
