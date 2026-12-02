/* _ZnwjPvj
 * operator new(unsigned int, void*, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51038
 * Address: 0x00510909  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: C++ allocation or deallocation operator
 * Source file candidate: thread.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51038
 * Status: analysis listing
 */

00510908 <_ZnwjPvj>:
  510908:	b570      	push	{r4, r5, r6, lr}
  51090a:	4b0b      	ldr	r3, [pc, #44]	(510938 <_ZnwjPvj+0x30>)
  51090c:	1c0d      	adds	r5, r1, #0
  51090e:	490b      	ldr	r1, [pc, #44]	(51093c <_ZnwjPvj+0x34>)
  510910:	447b      	add	r3, pc
  510912:	585c      	ldr	r4, [r3, r1]
  510914:	7821      	ldrb	r1, [r4, #0]
  510916:	2900      	cmp	r1, #0
  510918:	d101      	bne.n	51091e <_ZnwjPvj+0x16>
  51091a:	4290      	cmp	r0, r2
  51091c:	d801      	bhi.n	510922 <_ZnwjPvj+0x1a>
  51091e:	1c28      	adds	r0, r5, #0
  510920:	bd70      	pop	{r4, r5, r6, pc}
  510922:	4807      	ldr	r0, [pc, #28]	(510940 <_ZnwjPvj+0x38>)
  510924:	4a07      	ldr	r2, [pc, #28]	(510944 <_ZnwjPvj+0x3c>)
  510926:	216e      	movs	r1, #110
  510928:	1818      	adds	r0, r3, r0
  51092a:	189a      	adds	r2, r3, r2
  51092c:	f005 f8b6 	bl	515a9c <_ZN3glf6AssertEPKciS1_z>
  510930:	2801      	cmp	r0, #1
  510932:	d1f4      	bne.n	51091e <_ZnwjPvj+0x16>
  510934:	7020      	strb	r0, [r4, #0]
  510936:	e7f2      	b.n	51091e <_ZnwjPvj+0x16>
  510938:	00163274 	.word	0x00163274
  51093c:	000004e0 	.word	0x000004e0
  510940:	fff6cb98 	.word	0xfff6cb98
  510944:	fff6cbd0 	.word	0xfff6cbd0
