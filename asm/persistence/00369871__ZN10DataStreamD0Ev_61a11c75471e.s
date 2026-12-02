/* _ZN10DataStreamD0Ev
 * DataStream::~DataStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72431
 * Address: 0x00369871  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72431
 * Status: analysis listing
 */

00369870 <_ZN10DataStreamD0Ev>:
  369870:	b510      	push	{r4, lr}
  369872:	4b05      	ldr	r3, [pc, #20]	(369888 <_ZN10DataStreamD0Ev+0x18>)
  369874:	4a05      	ldr	r2, [pc, #20]	(36988c <_ZN10DataStreamD0Ev+0x1c>)
  369876:	1c04      	adds	r4, r0, #0
  369878:	447b      	add	r3, pc
  36987a:	589a      	ldr	r2, [r3, r2]
  36987c:	3208      	adds	r2, #8
  36987e:	6002      	str	r2, [r0, #0]
  369880:	f717 fdd0 	bl	281424 <_ZdlPv>
  369884:	1c20      	adds	r0, r4, #0
  369886:	bd10      	pop	{r4, pc}
  369888:	0030a30c 	.word	0x0030a30c
  36988c:	00002348 	.word	0x00002348
