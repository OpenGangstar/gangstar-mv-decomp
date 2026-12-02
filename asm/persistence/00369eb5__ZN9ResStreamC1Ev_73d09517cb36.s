/* _ZN9ResStreamC1Ev
 * ResStream::ResStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49048
 * Address: 0x00369eb5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:ResStream
 * Source file candidate: ResStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49048
 * Status: analysis listing
 */

00369eb4 <_ZN9ResStreamC1Ev>:
  369eb4:	b570      	push	{r4, r5, r6, lr}
  369eb6:	4c05      	ldr	r4, [pc, #20]	(369ecc <_ZN9ResStreamC1Ev+0x18>)
  369eb8:	1c05      	adds	r5, r0, #0
  369eba:	f7ff fb63 	bl	369584 <_ZN12BufferStreamC2Ev>
  369ebe:	4b04      	ldr	r3, [pc, #16]	(369ed0 <_ZN9ResStreamC1Ev+0x1c>)
  369ec0:	447c      	add	r4, pc
  369ec2:	1c28      	adds	r0, r5, #0
  369ec4:	58e3      	ldr	r3, [r4, r3]
  369ec6:	3308      	adds	r3, #8
  369ec8:	602b      	str	r3, [r5, #0]
  369eca:	bd70      	pop	{r4, r5, r6, pc}
  369ecc:	00309cc4 	.word	0x00309cc4
  369ed0:	00002498 	.word	0x00002498
