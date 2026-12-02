/* _ZN9ResStreamC2Ev
 * ResStream::ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60093
 * Address: 0x00369ed5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60093
 * Status: analysis listing
 */

00369ed4 <_ZN9ResStreamC2Ev>:
  369ed4:	b570      	push	{r4, r5, r6, lr}
  369ed6:	4c05      	ldr	r4, [pc, #20]	(369eec <_ZN9ResStreamC2Ev+0x18>)
  369ed8:	1c05      	adds	r5, r0, #0
  369eda:	f7ff fb53 	bl	369584 <_ZN12BufferStreamC2Ev>
  369ede:	4b04      	ldr	r3, [pc, #16]	(369ef0 <_ZN9ResStreamC2Ev+0x1c>)
  369ee0:	447c      	add	r4, pc
  369ee2:	1c28      	adds	r0, r5, #0
  369ee4:	58e3      	ldr	r3, [r4, r3]
  369ee6:	3308      	adds	r3, #8
  369ee8:	602b      	str	r3, [r5, #0]
  369eea:	bd70      	pop	{r4, r5, r6, pc}
  369eec:	00309ca4 	.word	0x00309ca4
  369ef0:	00002498 	.word	0x00002498
