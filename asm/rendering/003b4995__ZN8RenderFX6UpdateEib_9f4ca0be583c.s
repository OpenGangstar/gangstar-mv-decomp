/* _ZN8RenderFX6UpdateEib
 * RenderFX::Update(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51327
 * Address: 0x003b4995  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51327
 * Status: analysis listing
 */

003b4994 <_ZN8RenderFX6UpdateEib>:
  3b4994:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b4996:	465f      	mov	r7, fp
  3b4998:	4656      	mov	r6, sl
  3b499a:	464d      	mov	r5, r9
  3b499c:	4644      	mov	r4, r8
  3b499e:	b4f0      	push	{r4, r5, r6, r7}
  3b49a0:	4b39      	ldr	r3, [pc, #228]	(3b4a88 <_ZN8RenderFX6UpdateEib+0xf4>)
  3b49a2:	1c15      	adds	r5, r2, #0
  3b49a4:	4a39      	ldr	r2, [pc, #228]	(3b4a8c <_ZN8RenderFX6UpdateEib+0xf8>)
  3b49a6:	4698      	mov	r8, r3
  3b49a8:	44f8      	add	r8, pc
  3b49aa:	4693      	mov	fp, r2
  3b49ac:	4642      	mov	r2, r8
  3b49ae:	445a      	add	r2, fp
  3b49b0:	6813      	ldr	r3, [r2, #0]
  3b49b2:	b0cd      	sub	sp, #308
  3b49b4:	1c07      	adds	r7, r0, #0
  3b49b6:	681b      	ldr	r3, [r3, #0]
  3b49b8:	1c0c      	adds	r4, r1, #0
  3b49ba:	934b      	str	r3, [sp, #300]
  3b49bc:	6b80      	ldr	r0, [r0, #56]
  3b49be:	f7d3 fbfd 	bl	3881bc <_ZN7gameswf6player8get_rootEv>
  3b49c2:	4682      	mov	sl, r0
  3b49c4:	2800      	cmp	r0, #0
  3b49c6:	d001      	beq.n	3b49cc <_ZN8RenderFX6UpdateEib+0x38>
  3b49c8:	f7c6 fc2e 	bl	37b228 <_ZNK7gameswf11ref_counted7add_refEv>
  3b49cc:	1c20      	adds	r0, r4, #0
  3b49ce:	f6ca e9e0 	blx	27ed90 <_stack+0x1fed90>
  3b49d2:	492f      	ldr	r1, [pc, #188]	(3b4a90 <_ZN8RenderFX6UpdateEib+0xfc>)
  3b49d4:	f6ca eb6e 	blx	27f0b4 <_stack+0x1ff0b4>
  3b49d8:	1c2a      	adds	r2, r5, #0
  3b49da:	1c01      	adds	r1, r0, #0
  3b49dc:	4650      	mov	r0, sl
  3b49de:	f7d8 ff25 	bl	38d82c <_ZN7gameswf4root7advanceEfb>
  3b49e2:	23f8      	movs	r3, #248
  3b49e4:	58fb      	ldr	r3, [r7, r3]
  3b49e6:	065a      	lsls	r2, r3, #25
  3b49e8:	d411      	bmi.n	3b4a0e <_ZN8RenderFX6UpdateEib+0x7a>
  3b49ea:	1c3e      	adds	r6, r7, #0
  3b49ec:	2400      	movs	r4, #0
  3b49ee:	3674      	adds	r6, #116
  3b49f0:	ad01      	add	r5, sp, #4
  3b49f2:	46a1      	mov	r9, r4
  3b49f4:	6830      	ldr	r0, [r6, #0]
  3b49f6:	2800      	cmp	r0, #0
  3b49f8:	d005      	beq.n	3b4a06 <_ZN8RenderFX6UpdateEib+0x72>
  3b49fa:	6803      	ldr	r3, [r0, #0]
  3b49fc:	2298      	movs	r2, #152
  3b49fe:	589b      	ldr	r3, [r3, r2]
  3b4a00:	4798      	blx	r3
  3b4a02:	2801      	cmp	r0, #1
  3b4a04:	d017      	beq.n	3b4a36 <_ZN8RenderFX6UpdateEib+0xa2>
  3b4a06:	3401      	adds	r4, #1
  3b4a08:	3628      	adds	r6, #40
  3b4a0a:	2c04      	cmp	r4, #4
  3b4a0c:	d1f2      	bne.n	3b49f4 <_ZN8RenderFX6UpdateEib+0x60>
  3b4a0e:	4653      	mov	r3, sl
  3b4a10:	2b00      	cmp	r3, #0
  3b4a12:	d002      	beq.n	3b4a1a <_ZN8RenderFX6UpdateEib+0x86>
  3b4a14:	4650      	mov	r0, sl
  3b4a16:	f7c6 fdf3 	bl	37b600 <_ZN7gameswf11ref_counted8drop_refEv>
  3b4a1a:	4642      	mov	r2, r8
  3b4a1c:	445a      	add	r2, fp
  3b4a1e:	6813      	ldr	r3, [r2, #0]
  3b4a20:	9a4b      	ldr	r2, [sp, #300]
  3b4a22:	681b      	ldr	r3, [r3, #0]
  3b4a24:	429a      	cmp	r2, r3
  3b4a26:	d12d      	bne.n	3b4a84 <_ZN8RenderFX6UpdateEib+0xf0>
  3b4a28:	b04d      	add	sp, #308
  3b4a2a:	bc3c      	pop	{r2, r3, r4, r5}
  3b4a2c:	4690      	mov	r8, r2
  3b4a2e:	4699      	mov	r9, r3
  3b4a30:	46a2      	mov	sl, r4
  3b4a32:	46ab      	mov	fp, r5
  3b4a34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b4a36:	6833      	ldr	r3, [r6, #0]
  3b4a38:	2200      	movs	r2, #0
  3b4a3a:	612a      	str	r2, [r5, #16]
  3b4a3c:	60ea      	str	r2, [r5, #12]
  3b4a3e:	616a      	str	r2, [r5, #20]
  3b4a40:	464a      	mov	r2, r9
  3b4a42:	61aa      	str	r2, [r5, #24]
  3b4a44:	2202      	movs	r2, #2
  3b4a46:	60aa      	str	r2, [r5, #8]
  3b4a48:	602b      	str	r3, [r5, #0]
  3b4a4a:	2244      	movs	r2, #68
  3b4a4c:	5699      	ldrsb	r1, [r3, r2]
  3b4a4e:	1c1a      	adds	r2, r3, #0
  3b4a50:	3245      	adds	r2, #69
  3b4a52:	3101      	adds	r1, #1
  3b4a54:	d100      	bne.n	3b4a58 <_ZN8RenderFX6UpdateEib+0xc4>
  3b4a56:	6d1a      	ldr	r2, [r3, #80]
  3b4a58:	606a      	str	r2, [r5, #4]
  3b4a5a:	2325      	movs	r3, #37
  3b4a5c:	464a      	mov	r2, r9
  3b4a5e:	54ea      	strb	r2, [r5, r3]
  3b4a60:	464b      	mov	r3, r9
  3b4a62:	2224      	movs	r2, #36
  3b4a64:	1c38      	adds	r0, r7, #0
  3b4a66:	1c29      	adds	r1, r5, #0
  3b4a68:	61eb      	str	r3, [r5, #28]
  3b4a6a:	54ab      	strb	r3, [r5, r2]
  3b4a6c:	622c      	str	r4, [r5, #32]
  3b4a6e:	f7fe ffff 	bl	3b3a70 <_ZN8RenderFX9SendEventERNS_5EventE>
  3b4a72:	00a0      	lsls	r0, r4, #2
  3b4a74:	1900      	adds	r0, r0, r4
  3b4a76:	00c0      	lsls	r0, r0, #3
  3b4a78:	1838      	adds	r0, r7, r0
  3b4a7a:	3074      	adds	r0, #116
  3b4a7c:	2100      	movs	r1, #0
  3b4a7e:	f7d8 fa77 	bl	38cf70 <_ZN7gameswf9smart_ptrINS_9characterEE7set_refEPS1_>
  3b4a82:	e7c0      	b.n	3b4a06 <_ZN8RenderFX6UpdateEib+0x72>
  3b4a84:	f6c9 eee4 	blx	27e850 <_stack+0x1fe850>
  3b4a88:	002bf1dc 	.word	0x002bf1dc
  3b4a8c:	00002ec8 	.word	0x00002ec8
  3b4a90:	447a0000 	.word	0x447a0000
