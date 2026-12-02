/* _ZNK10HudElement8setAlphaEv
 * HudElement::setAlpha() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64946
 * Address: 0x002ba98d  Size: 0x1c8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64946
 * Status: analysis listing
 */

002ba98c <_ZNK10HudElement8setAlphaEv>:
  2ba98c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2ba98e:	1c04      	adds	r4, r0, #0
  2ba990:	f7c7 fd3a 	bl	282408 <_ZN11Application11GetInstanceEv>
  2ba994:	4b69      	ldr	r3, [pc, #420]	(2bab3c <_ZNK10HudElement8setAlphaEv+0x1b0>)
  2ba996:	4d6a      	ldr	r5, [pc, #424]	(2bab40 <_ZNK10HudElement8setAlphaEv+0x1b4>)
  2ba998:	58c3      	ldr	r3, [r0, r3]
  2ba99a:	447d      	add	r5, pc
  2ba99c:	6a18      	ldr	r0, [r3, #32]
  2ba99e:	6803      	ldr	r3, [r0, #0]
  2ba9a0:	691b      	ldr	r3, [r3, #16]
  2ba9a2:	4798      	blx	r3
  2ba9a4:	68e3      	ldr	r3, [r4, #12]
  2ba9a6:	069a      	lsls	r2, r3, #26
  2ba9a8:	d528      	bpl.n	2ba9fc <_ZNK10HudElement8setAlphaEv+0x70>
  2ba9aa:	2260      	movs	r2, #96
  2ba9ac:	4252      	negs	r2, r2
  2ba9ae:	2347      	movs	r3, #71
  2ba9b0:	54e2      	strb	r2, [r4, r3]
  2ba9b2:	2301      	movs	r3, #1
  2ba9b4:	425b      	negs	r3, r3
  2ba9b6:	2144      	movs	r1, #68
  2ba9b8:	5463      	strb	r3, [r4, r1]
  2ba9ba:	2145      	movs	r1, #69
  2ba9bc:	5463      	strb	r3, [r4, r1]
  2ba9be:	2146      	movs	r1, #70
  2ba9c0:	5463      	strb	r3, [r4, r1]
  2ba9c2:	214b      	movs	r1, #75
  2ba9c4:	5462      	strb	r2, [r4, r1]
  2ba9c6:	2148      	movs	r1, #72
  2ba9c8:	5463      	strb	r3, [r4, r1]
  2ba9ca:	2149      	movs	r1, #73
  2ba9cc:	5463      	strb	r3, [r4, r1]
  2ba9ce:	214a      	movs	r1, #74
  2ba9d0:	5463      	strb	r3, [r4, r1]
  2ba9d2:	214f      	movs	r1, #79
  2ba9d4:	5462      	strb	r2, [r4, r1]
  2ba9d6:	214c      	movs	r1, #76
  2ba9d8:	5463      	strb	r3, [r4, r1]
  2ba9da:	214d      	movs	r1, #77
  2ba9dc:	5463      	strb	r3, [r4, r1]
  2ba9de:	214e      	movs	r1, #78
  2ba9e0:	5463      	strb	r3, [r4, r1]
  2ba9e2:	2153      	movs	r1, #83
  2ba9e4:	5462      	strb	r2, [r4, r1]
  2ba9e6:	2250      	movs	r2, #80
  2ba9e8:	54a3      	strb	r3, [r4, r2]
  2ba9ea:	2251      	movs	r2, #81
  2ba9ec:	54a3      	strb	r3, [r4, r2]
  2ba9ee:	2252      	movs	r2, #82
  2ba9f0:	54a3      	strb	r3, [r4, r2]
  2ba9f2:	4b54      	ldr	r3, [pc, #336]	(2bab44 <_ZNK10HudElement8setAlphaEv+0x1b8>)
  2ba9f4:	3444      	adds	r4, #68
  2ba9f6:	58eb      	ldr	r3, [r5, r3]
  2ba9f8:	601c      	str	r4, [r3, #0]
  2ba9fa:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2ba9fc:	06da      	lsls	r2, r3, #27
  2ba9fe:	d527      	bpl.n	2baa50 <_ZNK10HudElement8setAlphaEv+0xc4>
  2baa00:	05c3      	lsls	r3, r0, #23
  2baa02:	d561      	bpl.n	2baac8 <_ZNK10HudElement8setAlphaEv+0x13c>
  2baa04:	23ff      	movs	r3, #255
  2baa06:	6563      	str	r3, [r4, #84]
  2baa08:	2301      	movs	r3, #1
  2baa0a:	425b      	negs	r3, r3
  2baa0c:	2247      	movs	r2, #71
  2baa0e:	54a3      	strb	r3, [r4, r2]
  2baa10:	2244      	movs	r2, #68
  2baa12:	54a3      	strb	r3, [r4, r2]
  2baa14:	2245      	movs	r2, #69
  2baa16:	54a3      	strb	r3, [r4, r2]
  2baa18:	2146      	movs	r1, #70
  2baa1a:	2233      	movs	r2, #51
  2baa1c:	5462      	strb	r2, [r4, r1]
  2baa1e:	214b      	movs	r1, #75
  2baa20:	5463      	strb	r3, [r4, r1]
  2baa22:	2148      	movs	r1, #72
  2baa24:	5463      	strb	r3, [r4, r1]
  2baa26:	2149      	movs	r1, #73
  2baa28:	5463      	strb	r3, [r4, r1]
  2baa2a:	214a      	movs	r1, #74
  2baa2c:	5462      	strb	r2, [r4, r1]
  2baa2e:	214f      	movs	r1, #79
  2baa30:	5463      	strb	r3, [r4, r1]
  2baa32:	214c      	movs	r1, #76
  2baa34:	5463      	strb	r3, [r4, r1]
  2baa36:	214d      	movs	r1, #77
  2baa38:	5463      	strb	r3, [r4, r1]
  2baa3a:	214e      	movs	r1, #78
  2baa3c:	5462      	strb	r2, [r4, r1]
  2baa3e:	2153      	movs	r1, #83
  2baa40:	5463      	strb	r3, [r4, r1]
  2baa42:	2150      	movs	r1, #80
  2baa44:	5463      	strb	r3, [r4, r1]
  2baa46:	2151      	movs	r1, #81
  2baa48:	5463      	strb	r3, [r4, r1]
  2baa4a:	2352      	movs	r3, #82
  2baa4c:	54e2      	strb	r2, [r4, r3]
  2baa4e:	e7d0      	b.n	2ba9f2 <_ZNK10HudElement8setAlphaEv+0x66>
  2baa50:	2206      	movs	r2, #6
  2baa52:	4013      	ands	r3, r2
  2baa54:	2b04      	cmp	r3, #4
  2baa56:	d002      	beq.n	2baa5e <_ZNK10HudElement8setAlphaEv+0xd2>
  2baa58:	23ff      	movs	r3, #255
  2baa5a:	6563      	str	r3, [r4, #84]
  2baa5c:	e7cd      	b.n	2ba9fa <_ZNK10HudElement8setAlphaEv+0x6e>
  2baa5e:	6c23      	ldr	r3, [r4, #64]
  2baa60:	6ba2      	ldr	r2, [r4, #56]
  2baa62:	4293      	cmp	r3, r2
  2baa64:	d354      	bcc.n	2bab10 <_ZNK10HudElement8setAlphaEv+0x184>
  2baa66:	6d60      	ldr	r0, [r4, #84]
  2baa68:	f7c4 e992 	blx	27ed90 <_stack+0x1fed90>
  2baa6c:	1c07      	adds	r7, r0, #0
  2baa6e:	6be0      	ldr	r0, [r4, #60]
  2baa70:	f7c4 e98e 	blx	27ed90 <_stack+0x1fed90>
  2baa74:	1c01      	adds	r1, r0, #0
  2baa76:	4834      	ldr	r0, [pc, #208]	(2bab48 <_ZNK10HudElement8setAlphaEv+0x1bc>)
  2baa78:	f7c4 eb1c 	blx	27f0b4 <_stack+0x1ff0b4>
  2baa7c:	4b33      	ldr	r3, [pc, #204]	(2bab4c <_ZNK10HudElement8setAlphaEv+0x1c0>)
  2baa7e:	1c06      	adds	r6, r0, #0
  2baa80:	58eb      	ldr	r3, [r5, r3]
  2baa82:	6818      	ldr	r0, [r3, #0]
  2baa84:	f7c4 e984 	blx	27ed90 <_stack+0x1fed90>
  2baa88:	1c01      	adds	r1, r0, #0
  2baa8a:	1c30      	adds	r0, r6, #0
  2baa8c:	f7c4 eb7e 	blx	27f18c <_stack+0x1ff18c>
  2baa90:	1c01      	adds	r1, r0, #0
  2baa92:	1c38      	adds	r0, r7, #0
  2baa94:	f7c3 ef06 	blx	27e8a4 <_stack+0x1fe8a4>
  2baa98:	f7c3 ef7c 	blx	27e994 <_stack+0x1fe994>
  2baa9c:	6b62      	ldr	r2, [r4, #52]
  2baa9e:	6560      	str	r0, [r4, #84]
  2baaa0:	2a00      	cmp	r2, #0
  2baaa2:	dd2f      	ble.n	2bab04 <_ZNK10HudElement8setAlphaEv+0x178>
  2baaa4:	4b2a      	ldr	r3, [pc, #168]	(2bab50 <_ZNK10HudElement8setAlphaEv+0x1c4>)
  2baaa6:	58eb      	ldr	r3, [r5, r3]
  2baaa8:	681e      	ldr	r6, [r3, #0]
  2baaaa:	1c30      	adds	r0, r6, #0
  2baaac:	f7fa feb6 	bl	2b581c <_ZNK11CHudManager13isInSniperHudEv>
  2baab0:	2800      	cmp	r0, #0
  2baab2:	d020      	beq.n	2baaf6 <_ZNK10HudElement8setAlphaEv+0x16a>
  2baab4:	6d62      	ldr	r2, [r4, #84]
  2baab6:	2ac8      	cmp	r2, #200
  2baab8:	dc27      	bgt.n	2bab0a <_ZNK10HudElement8setAlphaEv+0x17e>
  2baaba:	23c8      	movs	r3, #200
  2baabc:	6563      	str	r3, [r4, #84]
  2baabe:	20c8      	movs	r0, #200
  2baac0:	22c8      	movs	r2, #200
  2baac2:	2347      	movs	r3, #71
  2baac4:	54e0      	strb	r0, [r4, r3]
  2baac6:	e774      	b.n	2ba9b2 <_ZNK10HudElement8setAlphaEv+0x26>
  2baac8:	4b21      	ldr	r3, [pc, #132]	(2bab50 <_ZNK10HudElement8setAlphaEv+0x1c4>)
  2baaca:	58eb      	ldr	r3, [r5, r3]
  2baacc:	681e      	ldr	r6, [r3, #0]
  2baace:	1c30      	adds	r0, r6, #0
  2baad0:	f7fa fea4 	bl	2b581c <_ZNK11CHudManager13isInSniperHudEv>
  2baad4:	2800      	cmp	r0, #0
  2baad6:	d023      	beq.n	2bab20 <_ZNK10HudElement8setAlphaEv+0x194>
  2baad8:	23c8      	movs	r3, #200
  2baada:	6563      	str	r3, [r4, #84]
  2baadc:	22c8      	movs	r2, #200
  2baade:	2347      	movs	r3, #71
  2baae0:	54e2      	strb	r2, [r4, r3]
  2baae2:	2301      	movs	r3, #1
  2baae4:	425b      	negs	r3, r3
  2baae6:	2244      	movs	r2, #68
  2baae8:	54a3      	strb	r3, [r4, r2]
  2baaea:	2245      	movs	r2, #69
  2baaec:	54a3      	strb	r3, [r4, r2]
  2baaee:	2246      	movs	r2, #70
  2baaf0:	54a3      	strb	r3, [r4, r2]
  2baaf2:	6d62      	ldr	r2, [r4, #84]
  2baaf4:	e765      	b.n	2ba9c2 <_ZNK10HudElement8setAlphaEv+0x36>
  2baaf6:	1c30      	adds	r0, r6, #0
  2baaf8:	f7fa fe96 	bl	2b5828 <_ZNK11CHudManager13isInCameraHudEv>
  2baafc:	2800      	cmp	r0, #0
  2baafe:	d1d9      	bne.n	2baab4 <_ZNK10HudElement8setAlphaEv+0x128>
  2bab00:	6d60      	ldr	r0, [r4, #84]
  2bab02:	6b62      	ldr	r2, [r4, #52]
  2bab04:	4290      	cmp	r0, r2
  2bab06:	dc15      	bgt.n	2bab34 <_ZNK10HudElement8setAlphaEv+0x1a8>
  2bab08:	6562      	str	r2, [r4, #84]
  2bab0a:	0610      	lsls	r0, r2, #24
  2bab0c:	0e00      	lsrs	r0, r0, #24
  2bab0e:	e7d8      	b.n	2baac2 <_ZNK10HudElement8setAlphaEv+0x136>
  2bab10:	4a0e      	ldr	r2, [pc, #56]	(2bab4c <_ZNK10HudElement8setAlphaEv+0x1c0>)
  2bab12:	58aa      	ldr	r2, [r5, r2]
  2bab14:	6812      	ldr	r2, [r2, #0]
  2bab16:	18d3      	adds	r3, r2, r3
  2bab18:	6423      	str	r3, [r4, #64]
  2bab1a:	23ff      	movs	r3, #255
  2bab1c:	6563      	str	r3, [r4, #84]
  2bab1e:	e76c      	b.n	2ba9fa <_ZNK10HudElement8setAlphaEv+0x6e>
  2bab20:	1c30      	adds	r0, r6, #0
  2bab22:	f7fa fe81 	bl	2b5828 <_ZNK11CHudManager13isInCameraHudEv>
  2bab26:	2800      	cmp	r0, #0
  2bab28:	d1d6      	bne.n	2baad8 <_ZNK10HudElement8setAlphaEv+0x14c>
  2bab2a:	6b62      	ldr	r2, [r4, #52]
  2bab2c:	6562      	str	r2, [r4, #84]
  2bab2e:	0612      	lsls	r2, r2, #24
  2bab30:	0e12      	lsrs	r2, r2, #24
  2bab32:	e7d4      	b.n	2baade <_ZNK10HudElement8setAlphaEv+0x152>
  2bab34:	0600      	lsls	r0, r0, #24
  2bab36:	0e00      	lsrs	r0, r0, #24
  2bab38:	6d62      	ldr	r2, [r4, #84]
  2bab3a:	e7c2      	b.n	2baac2 <_ZNK10HudElement8setAlphaEv+0x136>
  2bab3c:	000179bc 	.word	0x000179bc
  2bab40:	003b91ea 	.word	0x003b91ea
  2bab44:	000017cc 	.word	0x000017cc
  2bab48:	437f0000 	.word	0x437f0000
  2bab4c:	00000778 	.word	0x00000778
  2bab50:	000034a4 	.word	0x000034a4
