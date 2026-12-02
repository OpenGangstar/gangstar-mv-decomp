/* _Z8SwfAllocjN3swf7MemHintE
 * SwfAlloc(unsigned int, swf::MemHint)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54009
 * Address: 0x00281629  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SwfAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54009
 * Status: analysis listing
 */

00281628 <_Z8SwfAllocjN3swf7MemHintE>:
  281628:	b510      	push	{r4, lr}
  28162a:	4b04      	ldr	r3, [pc, #16]	(28163c <_Z8SwfAllocjN3swf7MemHintE+0x14>)
  28162c:	4a04      	ldr	r2, [pc, #16]	(281640 <_Z8SwfAllocjN3swf7MemHintE+0x18>)
  28162e:	447b      	add	r3, pc
  281630:	189a      	adds	r2, r3, r2
  281632:	4b04      	ldr	r3, [pc, #16]	(281644 <_Z8SwfAllocjN3swf7MemHintE+0x1c>)
  281634:	f7ff fff0 	bl	281618 <_Z8SwfAllocjN3swf7MemHintEPKci>
  281638:	bd10      	pop	{r4, pc}
  28163a:	46c0      	nop			(mov r8, r8)
  28163c:	003f2556 	.word	0x003f2556
  281640:	fff4371c 	.word	0xfff4371c
  281644:	00000366 	.word	0x00000366
