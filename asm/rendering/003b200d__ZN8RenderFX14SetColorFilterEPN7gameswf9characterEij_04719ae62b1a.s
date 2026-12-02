/* _ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij
 * RenderFX::SetColorFilter(gameswf::character*, int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50298
 * Address: 0x003b200d  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50298
 * Status: analysis listing
 */

003b200c <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij>:
  3b200c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b200e:	465f      	mov	r7, fp
  3b2010:	4656      	mov	r6, sl
  3b2012:	464d      	mov	r5, r9
  3b2014:	4644      	mov	r4, r8
  3b2016:	b4f0      	push	{r4, r5, r6, r7}
  3b2018:	b087      	sub	sp, #28
  3b201a:	468b      	mov	fp, r1
  3b201c:	4691      	mov	r9, r2
  3b201e:	4698      	mov	r8, r3
  3b2020:	2a00      	cmp	r2, #0
  3b2022:	db48      	blt.n	3b20b6 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0xaa>
  3b2024:	2900      	cmp	r1, #0
  3b2026:	d046      	beq.n	3b20b6 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0xaa>
  3b2028:	6e0d      	ldr	r5, [r1, #96]
  3b202a:	68ab      	ldr	r3, [r5, #8]
  3b202c:	4599      	cmp	r9, r3
  3b202e:	da42      	bge.n	3b20b6 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0xaa>
  3b2030:	682b      	ldr	r3, [r5, #0]
  3b2032:	ac01      	add	r4, sp, #4
  3b2034:	a802      	add	r0, sp, #8
  3b2036:	9301      	str	r3, [sp, #4]
  3b2038:	2300      	movs	r3, #0
  3b203a:	60a3      	str	r3, [r4, #8]
  3b203c:	68a9      	ldr	r1, [r5, #8]
  3b203e:	6063      	str	r3, [r4, #4]
  3b2040:	60e3      	str	r3, [r4, #12]
  3b2042:	7423      	strb	r3, [r4, #16]
  3b2044:	4682      	mov	sl, r0
  3b2046:	f7c9 faf7 	bl	37b638 <_ZN7gameswf5arrayINS_6filterEE6resizeEi>
  3b204a:	68a3      	ldr	r3, [r4, #8]
  3b204c:	2b00      	cmp	r3, #0
  3b204e:	dd13      	ble.n	3b2078 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0x6c>
  3b2050:	2100      	movs	r1, #0
  3b2052:	468c      	mov	ip, r1
  3b2054:	6863      	ldr	r3, [r4, #4]
  3b2056:	686a      	ldr	r2, [r5, #4]
  3b2058:	185b      	adds	r3, r3, r1
  3b205a:	1852      	adds	r2, r2, r1
  3b205c:	cac1      	ldmia	r2!, {r0, r6, r7}
  3b205e:	c3c1      	stmia	r3!, {r0, r6, r7}
  3b2060:	cac1      	ldmia	r2!, {r0, r6, r7}
  3b2062:	c3c1      	stmia	r3!, {r0, r6, r7}
  3b2064:	cac1      	ldmia	r2!, {r0, r6, r7}
  3b2066:	c3c1      	stmia	r3!, {r0, r6, r7}
  3b2068:	cac0      	ldmia	r2!, {r6, r7}
  3b206a:	c3c0      	stmia	r3!, {r6, r7}
  3b206c:	68a3      	ldr	r3, [r4, #8]
  3b206e:	2001      	movs	r0, #1
  3b2070:	4484      	add	ip, r0
  3b2072:	312c      	adds	r1, #44
  3b2074:	459c      	cmp	ip, r3
  3b2076:	dbed      	blt.n	3b2054 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0x48>
  3b2078:	232c      	movs	r3, #44
  3b207a:	464f      	mov	r7, r9
  3b207c:	435f      	muls	r7, r3
  3b207e:	6863      	ldr	r3, [r4, #4]
  3b2080:	19df      	adds	r7, r3, r7
  3b2082:	683b      	ldr	r3, [r7, #0]
  3b2084:	2b00      	cmp	r3, #0
  3b2086:	d01d      	beq.n	3b20c4 <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0xb8>
  3b2088:	2b02      	cmp	r3, #2
  3b208a:	d108      	bne.n	3b209e <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0x92>
  3b208c:	4642      	mov	r2, r8
  3b208e:	0a13      	lsrs	r3, r2, #8
  3b2090:	717b      	strb	r3, [r7, #5]
  3b2092:	0c13      	lsrs	r3, r2, #16
  3b2094:	4640      	mov	r0, r8
  3b2096:	71bb      	strb	r3, [r7, #6]
  3b2098:	0e13      	lsrs	r3, r2, #24
  3b209a:	7138      	strb	r0, [r7, #4]
  3b209c:	71fb      	strb	r3, [r7, #7]
  3b209e:	4658      	mov	r0, fp
  3b20a0:	1c21      	adds	r1, r4, #0
  3b20a2:	f7e2 fd75 	bl	394b90 <_ZN7gameswf9character10set_effectERKNS_6effectE>
  3b20a6:	4650      	mov	r0, sl
  3b20a8:	2100      	movs	r1, #0
  3b20aa:	f7c9 fac5 	bl	37b638 <_ZN7gameswf5arrayINS_6filterEE6resizeEi>
  3b20ae:	4650      	mov	r0, sl
  3b20b0:	2100      	movs	r1, #0
  3b20b2:	f7c5 fd4d 	bl	377b50 <_ZN7gameswf5arrayINS_6filterEE7reserveEi>
  3b20b6:	b007      	add	sp, #28
  3b20b8:	bc3c      	pop	{r2, r3, r4, r5}
  3b20ba:	4690      	mov	r8, r2
  3b20bc:	4699      	mov	r9, r3
  3b20be:	46a2      	mov	sl, r4
  3b20c0:	46ab      	mov	fp, r5
  3b20c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b20c4:	4646      	mov	r6, r8
  3b20c6:	0a33      	lsrs	r3, r6, #8
  3b20c8:	717b      	strb	r3, [r7, #5]
  3b20ca:	0c33      	lsrs	r3, r6, #16
  3b20cc:	4642      	mov	r2, r8
  3b20ce:	71bb      	strb	r3, [r7, #6]
  3b20d0:	0e33      	lsrs	r3, r6, #24
  3b20d2:	713a      	strb	r2, [r7, #4]
  3b20d4:	71fb      	strb	r3, [r7, #7]
  3b20d6:	e7e2      	b.n	3b209e <_ZN8RenderFX14SetColorFilterEPN7gameswf9characterEij+0x92>
