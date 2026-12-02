/* _ZN4Data14ActorWaitGetInD2Ev
 * Data::ActorWaitGetIn::~ActorWaitGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57950
 * Address: 0x002ef235  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWaitGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57950
 * Status: analysis listing
 */

002ef234 <_ZN4Data14ActorWaitGetInD2Ev>:
  2ef234:	b510      	push	{r4, lr}
  2ef236:	4b09      	ldr	r3, [pc, #36]	(2ef25c <_ZN4Data14ActorWaitGetInD2Ev+0x28>)
  2ef238:	4a09      	ldr	r2, [pc, #36]	(2ef260 <_ZN4Data14ActorWaitGetInD2Ev+0x2c>)
  2ef23a:	1c04      	adds	r4, r0, #0
  2ef23c:	447b      	add	r3, pc
  2ef23e:	589a      	ldr	r2, [r3, r2]
  2ef240:	3208      	adds	r2, #8
  2ef242:	6002      	str	r2, [r0, #0]
  2ef244:	68c0      	ldr	r0, [r0, #12]
  2ef246:	2800      	cmp	r0, #0
  2ef248:	d001      	beq.n	2ef24e <_ZN4Data14ActorWaitGetInD2Ev+0x1a>
  2ef24a:	f792 f8e5 	bl	281418 <_ZdaPv>
  2ef24e:	6960      	ldr	r0, [r4, #20]
  2ef250:	2800      	cmp	r0, #0
  2ef252:	d001      	beq.n	2ef258 <_ZN4Data14ActorWaitGetInD2Ev+0x24>
  2ef254:	f792 f8e0 	bl	281418 <_ZdaPv>
  2ef258:	1c20      	adds	r0, r4, #0
  2ef25a:	bd10      	pop	{r4, pc}
  2ef25c:	00384948 	.word	0x00384948
  2ef260:	0000320c 	.word	0x0000320c
