/* _ZN7MiniMap27deregisterAllForMapTrackingEv
 * MiniMap::deregisterAllForMapTracking()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62442
 * Address: 0x002bbc45  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62442
 * Status: analysis listing
 */

002bbc44 <_ZN7MiniMap27deregisterAllForMapTrackingEv>:
  2bbc44:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bbc46:	4657      	mov	r7, sl
  2bbc48:	4646      	mov	r6, r8
  2bbc4a:	b4c0      	push	{r6, r7}
  2bbc4c:	1c07      	adds	r7, r0, #0
  2bbc4e:	6dc4      	ldr	r4, [r0, #92]
  2bbc50:	481a      	ldr	r0, [pc, #104]	(2bbcbc <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x78>)
  2bbc52:	4e1b      	ldr	r6, [pc, #108]	(2bbcc0 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x7c>)
  2bbc54:	2224      	movs	r2, #36
  2bbc56:	375c      	adds	r7, #92
  2bbc58:	4680      	mov	r8, r0
  2bbc5a:	4692      	mov	sl, r2
  2bbc5c:	447e      	add	r6, pc
  2bbc5e:	42a7      	cmp	r7, r4
  2bbc60:	d024      	beq.n	2bbcac <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x68>
  2bbc62:	68a3      	ldr	r3, [r4, #8]
  2bbc64:	2b00      	cmp	r3, #0
  2bbc66:	d00d      	beq.n	2bbc84 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x40>
  2bbc68:	4640      	mov	r0, r8
  2bbc6a:	5831      	ldr	r1, [r6, r0]
  2bbc6c:	4650      	mov	r0, sl
  2bbc6e:	5c1a      	ldrb	r2, [r3, r0]
  2bbc70:	6824      	ldr	r4, [r4, #0]
  2bbc72:	5c8a      	ldrb	r2, [r1, r2]
  2bbc74:	0612      	lsls	r2, r2, #24
  2bbc76:	1612      	asrs	r2, r2, #24
  2bbc78:	1c11      	adds	r1, r2, #0
  2bbc7a:	3915      	subs	r1, #21
  2bbc7c:	2901      	cmp	r1, #1
  2bbc7e:	d9ee      	bls.n	2bbc5e <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x1a>
  2bbc80:	2a18      	cmp	r2, #24
  2bbc82:	d017      	beq.n	2bbcb4 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x70>
  2bbc84:	68e5      	ldr	r5, [r4, #12]
  2bbc86:	2d00      	cmp	r5, #0
  2bbc88:	d005      	beq.n	2bbc96 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x52>
  2bbc8a:	1c28      	adds	r0, r5, #0
  2bbc8c:	f0a7 fa14 	bl	3630b8 <_ZN10AnimObjectD1Ev>
  2bbc90:	1c28      	adds	r0, r5, #0
  2bbc92:	f7c5 fbc7 	bl	281424 <_ZdlPv>
  2bbc96:	6825      	ldr	r5, [r4, #0]
  2bbc98:	6863      	ldr	r3, [r4, #4]
  2bbc9a:	1c20      	adds	r0, r4, #0
  2bbc9c:	2100      	movs	r1, #0
  2bbc9e:	601d      	str	r5, [r3, #0]
  2bbca0:	606b      	str	r3, [r5, #4]
  2bbca2:	1c2c      	adds	r4, r5, #0
  2bbca4:	f7c5 fb88 	bl	2813b8 <_Z10CustomFreePvi>
  2bbca8:	42a7      	cmp	r7, r4
  2bbcaa:	d1da      	bne.n	2bbc62 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x1e>
  2bbcac:	bc0c      	pop	{r2, r3}
  2bbcae:	4690      	mov	r8, r2
  2bbcb0:	469a      	mov	sl, r3
  2bbcb2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bbcb4:	6d1b      	ldr	r3, [r3, #80]
  2bbcb6:	2b05      	cmp	r3, #5
  2bbcb8:	d1e4      	bne.n	2bbc84 <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x40>
  2bbcba:	e7d0      	b.n	2bbc5e <_ZN7MiniMap27deregisterAllForMapTrackingEv+0x1a>
  2bbcbc:	000005a4 	.word	0x000005a4
  2bbcc0:	003b7f28 	.word	0x003b7f28
