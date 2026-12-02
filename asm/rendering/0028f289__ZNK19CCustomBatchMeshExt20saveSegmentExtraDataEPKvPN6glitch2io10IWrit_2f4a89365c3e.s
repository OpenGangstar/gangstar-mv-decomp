/* _ZNK19CCustomBatchMeshExt20saveSegmentExtraDataEPKvPN6glitch2io10IWriteFileEb
 * CCustomBatchMeshExt::saveSegmentExtraData(void const*, glitch::io::IWriteFile*, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59673
 * Address: 0x0028f289  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchMeshExt
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59673
 * Status: analysis listing
 */

0028f288 <_ZNK19CCustomBatchMeshExt20saveSegmentExtraDataEPKvPN6glitch2io10IWriteFileEb>:
  28f288:	b570      	push	{r4, r5, r6, lr}
  28f28a:	680e      	ldr	r6, [r1, #0]
  28f28c:	b084      	sub	sp, #16
  28f28e:	466d      	mov	r5, sp
  28f290:	1c31      	adds	r1, r6, #0
  28f292:	1e48      	subs	r0, r1, #1
  28f294:	4181      	sbcs	r1, r0
  28f296:	350f      	adds	r5, #15
  28f298:	4249      	negs	r1, r1
  28f29a:	466c      	mov	r4, sp
  28f29c:	7029      	strb	r1, [r5, #0]
  28f29e:	7123      	strb	r3, [r4, #4]
  28f2a0:	4668      	mov	r0, sp
  28f2a2:	2300      	movs	r3, #0
  28f2a4:	1c29      	adds	r1, r5, #0
  28f2a6:	9302      	str	r3, [sp, #8]
  28f2a8:	9200      	str	r2, [sp, #0]
  28f2aa:	f7ff fe89 	bl	28efc0 <_ZlsIhER15WriteFileStreamS1_RKT_>
  28f2ae:	782b      	ldrb	r3, [r5, #0]
  28f2b0:	2b00      	cmp	r3, #0
  28f2b2:	d003      	beq.n	28f2bc <_ZNK19CCustomBatchMeshExt20saveSegmentExtraDataEPKvPN6glitch2io10IWriteFileEb+0x34>
  28f2b4:	4668      	mov	r0, sp
  28f2b6:	1c31      	adds	r1, r6, #0
  28f2b8:	f7ff ff5e 	bl	28f178 <_ZlsI11SSegmentExtER15WriteFileStreamS2_RKT_>
  28f2bc:	b004      	add	sp, #16
  28f2be:	bd70      	pop	{r4, r5, r6, pc}
