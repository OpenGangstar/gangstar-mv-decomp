/* _ZN14CStreamTexture7loadAllEv
 * CStreamTexture::loadAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63099
 * Address: 0x002e03c5  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63099
 * Status: analysis listing
 */

002e03c4 <_ZN14CStreamTexture7loadAllEv>:
  2e03c4:	b530      	push	{r4, r5, lr}
  2e03c6:	2380      	movs	r3, #128
  2e03c8:	b083      	sub	sp, #12
  2e03ca:	035b      	lsls	r3, r3, #13
  2e03cc:	1c05      	adds	r5, r0, #0
  2e03ce:	9301      	str	r3, [sp, #4]
  2e03d0:	ac01      	add	r4, sp, #4
  2e03d2:	1c28      	adds	r0, r5, #0
  2e03d4:	1c21      	adds	r1, r4, #0
  2e03d6:	f7ff fd37 	bl	2dfe48 <_ZN14CStreamTexture14loadPVRTextureERi>
  2e03da:	2800      	cmp	r0, #0
  2e03dc:	d0f9      	beq.n	2e03d2 <_ZN14CStreamTexture7loadAllEv+0xe>
  2e03de:	b003      	add	sp, #12
  2e03e0:	bd30      	pop	{r4, r5, pc}
