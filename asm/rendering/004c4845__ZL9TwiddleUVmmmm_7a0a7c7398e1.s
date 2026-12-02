/* _ZL9TwiddleUVmmmm
 * TwiddleUV(unsigned long, unsigned long, unsigned long, unsigned long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 34085
 * Address: 0x004c4845  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:PVRTDecompress.cpp
 * Source file candidate: PVRTDecompress.cpp
 * Section: .text
 * Local source marker: (34076, 'PVRTDecompress.cpp')
 * Alias local source evidence: [(34076, 'PVRTDecompress.cpp')]
 * Alias symbol indices: 34085
 * Status: analysis listing
 */

004c4844 <_ZL9TwiddleUVmmmm>:
  4c4844:	b5f0      	push	{r4, r5, r6, r7, lr}
  4c4846:	469c      	mov	ip, r3
  4c4848:	4288      	cmp	r0, r1
  4c484a:	d301      	bcc.n	4c4850 <_ZL9TwiddleUVmmmm+0xc>
  4c484c:	4694      	mov	ip, r2
  4c484e:	1c08      	adds	r0, r1, #0
  4c4850:	2801      	cmp	r0, #1
  4c4852:	d916      	bls.n	4c4882 <_ZL9TwiddleUVmmmm+0x3e>
  4c4854:	2600      	movs	r6, #0
  4c4856:	2501      	movs	r5, #1
  4c4858:	2401      	movs	r4, #1
  4c485a:	2700      	movs	r7, #0
  4c485c:	e000      	b.n	4c4860 <_ZL9TwiddleUVmmmm+0x1c>
  4c485e:	00ad      	lsls	r5, r5, #2
  4c4860:	4214      	tst	r4, r2
  4c4862:	d000      	beq.n	4c4866 <_ZL9TwiddleUVmmmm+0x22>
  4c4864:	432f      	orrs	r7, r5
  4c4866:	421c      	tst	r4, r3
  4c4868:	d001      	beq.n	4c486e <_ZL9TwiddleUVmmmm+0x2a>
  4c486a:	0069      	lsls	r1, r5, #1
  4c486c:	430f      	orrs	r7, r1
  4c486e:	0064      	lsls	r4, r4, #1
  4c4870:	3601      	adds	r6, #1
  4c4872:	42a0      	cmp	r0, r4
  4c4874:	d8f3      	bhi.n	4c485e <_ZL9TwiddleUVmmmm+0x1a>
  4c4876:	0073      	lsls	r3, r6, #1
  4c4878:	4660      	mov	r0, ip
  4c487a:	40f0      	lsrs	r0, r6
  4c487c:	4098      	lsls	r0, r3
  4c487e:	4338      	orrs	r0, r7
  4c4880:	bdf0      	pop	{r4, r5, r6, r7, pc}
  4c4882:	2300      	movs	r3, #0
  4c4884:	2600      	movs	r6, #0
  4c4886:	2700      	movs	r7, #0
  4c4888:	e7f6      	b.n	4c4878 <_ZL9TwiddleUVmmmm+0x34>
