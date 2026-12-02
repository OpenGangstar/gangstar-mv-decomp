/* _ZN4Data14ActorSneakFromD0Ev
 * Data::ActorSneakFrom::~ActorSneakFrom()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46871
 * Address: 0x002f5b51  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSneakFrom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46871
 * Status: analysis listing
 */

002f5b50 <_ZN4Data14ActorSneakFromD0Ev>:
  2f5b50:	b510      	push	{r4, lr}
  2f5b52:	4b08      	ldr	r3, [pc, #32]	(2f5b74 <_ZN4Data14ActorSneakFromD0Ev+0x24>)
  2f5b54:	4a08      	ldr	r2, [pc, #32]	(2f5b78 <_ZN4Data14ActorSneakFromD0Ev+0x28>)
  2f5b56:	1c04      	adds	r4, r0, #0
  2f5b58:	447b      	add	r3, pc
  2f5b5a:	589a      	ldr	r2, [r3, r2]
  2f5b5c:	3208      	adds	r2, #8
  2f5b5e:	6002      	str	r2, [r0, #0]
  2f5b60:	6900      	ldr	r0, [r0, #16]
  2f5b62:	2800      	cmp	r0, #0
  2f5b64:	d001      	beq.n	2f5b6a <_ZN4Data14ActorSneakFromD0Ev+0x1a>
  2f5b66:	f78b fc57 	bl	281418 <_ZdaPv>
  2f5b6a:	1c20      	adds	r0, r4, #0
  2f5b6c:	f78b fc5a 	bl	281424 <_ZdlPv>
  2f5b70:	1c20      	adds	r0, r4, #0
  2f5b72:	bd10      	pop	{r4, pc}
  2f5b74:	0037e02c 	.word	0x0037e02c
  2f5b78:	00002130 	.word	0x00002130
