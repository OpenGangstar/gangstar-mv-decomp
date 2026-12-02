/* _ZN4Data13ActorSetAnim2D0Ev
 * Data::ActorSetAnim2::~ActorSetAnim2()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71441
 * Address: 0x002f5a49  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim2
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71441
 * Status: analysis listing
 */

002f5a48 <_ZN4Data13ActorSetAnim2D0Ev>:
  2f5a48:	b510      	push	{r4, lr}
  2f5a4a:	4b08      	ldr	r3, [pc, #32]	(2f5a6c <_ZN4Data13ActorSetAnim2D0Ev+0x24>)
  2f5a4c:	4a08      	ldr	r2, [pc, #32]	(2f5a70 <_ZN4Data13ActorSetAnim2D0Ev+0x28>)
  2f5a4e:	1c04      	adds	r4, r0, #0
  2f5a50:	447b      	add	r3, pc
  2f5a52:	589a      	ldr	r2, [r3, r2]
  2f5a54:	3208      	adds	r2, #8
  2f5a56:	6002      	str	r2, [r0, #0]
  2f5a58:	6940      	ldr	r0, [r0, #20]
  2f5a5a:	2800      	cmp	r0, #0
  2f5a5c:	d001      	beq.n	2f5a62 <_ZN4Data13ActorSetAnim2D0Ev+0x1a>
  2f5a5e:	f78b fcdb 	bl	281418 <_ZdaPv>
  2f5a62:	1c20      	adds	r0, r4, #0
  2f5a64:	f78b fcde 	bl	281424 <_ZdlPv>
  2f5a68:	1c20      	adds	r0, r4, #0
  2f5a6a:	bd10      	pop	{r4, pc}
  2f5a6c:	0037e134 	.word	0x0037e134
  2f5a70:	00002c40 	.word	0x00002c40
