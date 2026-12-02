/* _Z8SwfAllocjN3swf7MemHintEPKci
 * SwfAlloc(unsigned int, swf::MemHint, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57991
 * Address: 0x00281619  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SwfAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57991
 * Status: analysis listing
 */

00281618 <_Z8SwfAllocjN3swf7MemHintEPKci>:
  281618:	b510      	push	{r4, lr}
  28161a:	1c11      	adds	r1, r2, #0
  28161c:	1c1a      	adds	r2, r3, #0
  28161e:	2300      	movs	r3, #0
  281620:	f7ff ff7e 	bl	281520 <_Z11CustomAllocjPKcii>
  281624:	bd10      	pop	{r4, pc}
