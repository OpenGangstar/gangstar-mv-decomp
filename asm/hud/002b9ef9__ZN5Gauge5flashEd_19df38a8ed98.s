/* _ZN5Gauge5flashEd
 * Gauge::flash(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64844
 * Address: 0x002b9ef9  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64844
 * Status: analysis listing
 */

002b9ef8 <_ZN5Gauge5flashEd>:
  2b9ef8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b9efa:	4647      	mov	r7, r8
  2b9efc:	b480      	push	{r7}
  2b9efe:	1c04      	adds	r4, r0, #0
  2b9f00:	1c19      	adds	r1, r3, #0
  2b9f02:	1c10      	adds	r0, r2, #0
  2b9f04:	23ff      	movs	r3, #255
  2b9f06:	2200      	movs	r2, #0
  2b9f08:	6422      	str	r2, [r4, #64]
  2b9f0a:	6563      	str	r3, [r4, #84]
  2b9f0c:	4690      	mov	r8, r2
  2b9f0e:	6f22      	ldr	r2, [r4, #112]
  2b9f10:	6f63      	ldr	r3, [r4, #116]
  2b9f12:	f7c5 e828 	blx	27ef64 <_stack+0x1fef64>
  2b9f16:	6fe7      	ldr	r7, [r4, #124]
  2b9f18:	1c05      	adds	r5, r0, #0
  2b9f1a:	1c0e      	adds	r6, r1, #0
  2b9f1c:	6725      	str	r5, [r4, #112]
  2b9f1e:	6766      	str	r6, [r4, #116]
  2b9f20:	0078      	lsls	r0, r7, #1
  2b9f22:	f7c5 e916 	blx	27f150 <_stack+0x1ff150>
  2b9f26:	1c02      	adds	r2, r0, #0
  2b9f28:	1c0b      	adds	r3, r1, #0
  2b9f2a:	1c28      	adds	r0, r5, #0
  2b9f2c:	1c31      	adds	r1, r6, #0
  2b9f2e:	f7c4 eccc 	blx	27e8c8 <_stack+0x1fe8c8>
  2b9f32:	2800      	cmp	r0, #0
  2b9f34:	d110      	bne.n	2b9f58 <_ZN5Gauge5flashEd+0x60>
  2b9f36:	1c38      	adds	r0, r7, #0
  2b9f38:	f7c5 e90a 	blx	27f150 <_stack+0x1ff150>
  2b9f3c:	1c02      	adds	r2, r0, #0
  2b9f3e:	1c0b      	adds	r3, r1, #0
  2b9f40:	1c28      	adds	r0, r5, #0
  2b9f42:	1c31      	adds	r1, r6, #0
  2b9f44:	f7c4 ecc0 	blx	27e8c8 <_stack+0x1fe8c8>
  2b9f48:	2800      	cmp	r0, #0
  2b9f4a:	d002      	beq.n	2b9f52 <_ZN5Gauge5flashEd+0x5a>
  2b9f4c:	2201      	movs	r2, #1
  2b9f4e:	2378      	movs	r3, #120
  2b9f50:	54e2      	strb	r2, [r4, r3]
  2b9f52:	bc04      	pop	{r2}
  2b9f54:	4690      	mov	r8, r2
  2b9f56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b9f58:	2378      	movs	r3, #120
  2b9f5a:	4642      	mov	r2, r8
  2b9f5c:	54e2      	strb	r2, [r4, r3]
  2b9f5e:	4b03      	ldr	r3, [pc, #12]	(2b9f6c <_ZN5Gauge5flashEd+0x74>)
  2b9f60:	4a01      	ldr	r2, [pc, #4]	(2b9f68 <_ZN5Gauge5flashEd+0x70>)
  2b9f62:	6722      	str	r2, [r4, #112]
  2b9f64:	6763      	str	r3, [r4, #116]
  2b9f66:	e7f4      	b.n	2b9f52 <_ZN5Gauge5flashEd+0x5a>
  2b9f68:	00000000 	.word	0x00000000
  2b9f6c:	00000000 	.word	0x00000000
