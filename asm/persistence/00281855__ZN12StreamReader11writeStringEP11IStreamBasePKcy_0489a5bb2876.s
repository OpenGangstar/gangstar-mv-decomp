/* _ZN12StreamReader11writeStringEP11IStreamBasePKcy
 * StreamReader::writeString(IStreamBase*, char const*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57621
 * Address: 0x00281855  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: StreamReader.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57621
 * Status: analysis listing
 */

00281854 <_ZN12StreamReader11writeStringEP11IStreamBasePKcy>:
  281854:	b5f0      	push	{r4, r5, r6, r7, lr}
  281856:	b083      	sub	sp, #12
  281858:	9201      	str	r2, [sp, #4]
  28185a:	1c1f      	adds	r7, r3, #0
  28185c:	6803      	ldr	r3, [r0, #0]
  28185e:	1c04      	adds	r4, r0, #0
  281860:	1c0e      	adds	r6, r1, #0
  281862:	699b      	ldr	r3, [r3, #24]
  281864:	1c15      	adds	r5, r2, #0
  281866:	a901      	add	r1, sp, #4
  281868:	469c      	mov	ip, r3
  28186a:	2204      	movs	r2, #4
  28186c:	2300      	movs	r3, #0
  28186e:	47e0      	blx	ip
  281870:	6823      	ldr	r3, [r4, #0]
  281872:	1c31      	adds	r1, r6, #0
  281874:	1c2a      	adds	r2, r5, #0
  281876:	699b      	ldr	r3, [r3, #24]
  281878:	1c20      	adds	r0, r4, #0
  28187a:	469c      	mov	ip, r3
  28187c:	1c3b      	adds	r3, r7, #0
  28187e:	47e0      	blx	ip
  281880:	b003      	add	sp, #12
  281882:	2001      	movs	r0, #1
  281884:	bdf0      	pop	{r4, r5, r6, r7, pc}
