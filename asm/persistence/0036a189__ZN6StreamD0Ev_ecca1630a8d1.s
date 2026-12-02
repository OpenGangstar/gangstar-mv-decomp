/* _ZN6StreamD0Ev
 * Stream::~Stream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53479
 * Address: 0x0036a189  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53479
 * Status: analysis listing
 */

0036a188 <_ZN6StreamD0Ev>:
  36a188:	b510      	push	{r4, lr}
  36a18a:	4b05      	ldr	r3, [pc, #20]	(36a1a0 <_ZN6StreamD0Ev+0x18>)
  36a18c:	4a05      	ldr	r2, [pc, #20]	(36a1a4 <_ZN6StreamD0Ev+0x1c>)
  36a18e:	1c04      	adds	r4, r0, #0
  36a190:	447b      	add	r3, pc
  36a192:	589a      	ldr	r2, [r3, r2]
  36a194:	3208      	adds	r2, #8
  36a196:	6002      	str	r2, [r0, #0]
  36a198:	f717 f944 	bl	281424 <_ZdlPv>
  36a19c:	1c20      	adds	r0, r4, #0
  36a19e:	bd10      	pop	{r4, pc}
  36a1a0:	003099f4 	.word	0x003099f4
  36a1a4:	00002348 	.word	0x00002348
