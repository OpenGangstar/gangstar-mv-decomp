/* _ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb
 * RenderFX::SetText(gameswf::character*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54288
 * Address: 0x003b1965  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54288
 * Status: analysis listing
 */

003b1964 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb>:
  3b1964:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b1966:	4657      	mov	r7, sl
  3b1968:	4646      	mov	r6, r8
  3b196a:	b4c0      	push	{r6, r7}
  3b196c:	4c18      	ldr	r4, [pc, #96]	(3b19d0 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x6c>)
  3b196e:	4e19      	ldr	r6, [pc, #100]	(3b19d4 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x70>)
  3b1970:	469a      	mov	sl, r3
  3b1972:	447c      	add	r4, pc
  3b1974:	59a3      	ldr	r3, [r4, r6]
  3b1976:	b087      	sub	sp, #28
  3b1978:	1c0d      	adds	r5, r1, #0
  3b197a:	681b      	ldr	r3, [r3, #0]
  3b197c:	4690      	mov	r8, r2
  3b197e:	9305      	str	r3, [sp, #20]
  3b1980:	2900      	cmp	r1, #0
  3b1982:	d006      	beq.n	3b1992 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x2e>
  3b1984:	680b      	ldr	r3, [r1, #0]
  3b1986:	1c08      	adds	r0, r1, #0
  3b1988:	2120      	movs	r1, #32
  3b198a:	689b      	ldr	r3, [r3, #8]
  3b198c:	4798      	blx	r3
  3b198e:	2800      	cmp	r0, #0
  3b1990:	d109      	bne.n	3b19a6 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x42>
  3b1992:	59a3      	ldr	r3, [r4, r6]
  3b1994:	9a05      	ldr	r2, [sp, #20]
  3b1996:	681b      	ldr	r3, [r3, #0]
  3b1998:	429a      	cmp	r2, r3
  3b199a:	d117      	bne.n	3b19cc <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x68>
  3b199c:	b007      	add	sp, #28
  3b199e:	bc0c      	pop	{r2, r3}
  3b19a0:	4690      	mov	r8, r2
  3b19a2:	469a      	mov	sl, r3
  3b19a4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b19a6:	4641      	mov	r1, r8
  3b19a8:	4668      	mov	r0, sp
  3b19aa:	f7a3 f97b 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b19ae:	466f      	mov	r7, sp
  3b19b0:	1c28      	adds	r0, r5, #0
  3b19b2:	4669      	mov	r1, sp
  3b19b4:	4652      	mov	r2, sl
  3b19b6:	f7ef fb93 	bl	3a10e0 <_ZN7gameswf19edit_text_character14set_text_valueERKNS_9tu_stringEb>
  3b19ba:	2300      	movs	r3, #0
  3b19bc:	56fb      	ldrsb	r3, [r7, r3]
  3b19be:	3301      	adds	r3, #1
  3b19c0:	d1e7      	bne.n	3b1992 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x2e>
  3b19c2:	9803      	ldr	r0, [sp, #12]
  3b19c4:	9902      	ldr	r1, [sp, #8]
  3b19c6:	f7c5 ff4d 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b19ca:	e7e2      	b.n	3b1992 <_ZN8RenderFX7SetTextEPN7gameswf9characterEPKcb+0x2e>
  3b19cc:	f6cc ef40 	blx	27e850 <_stack+0x1fe850>
  3b19d0:	002c2212 	.word	0x002c2212
  3b19d4:	00002ec8 	.word	0x00002ec8
