/* _ZN6MenuFXD2Ev
 * MenuFX::~MenuFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72126
 * Address: 0x003b3875  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72126
 * Status: analysis listing
 */

003b3874 <_ZN6MenuFXD2Ev>:
  3b3874:	b570      	push	{r4, r5, r6, lr}
  3b3876:	4b22      	ldr	r3, [pc, #136]	(3b3900 <_ZN6MenuFXD2Ev+0x8c>)
  3b3878:	4a22      	ldr	r2, [pc, #136]	(3b3904 <_ZN6MenuFXD2Ev+0x90>)
  3b387a:	1c04      	adds	r4, r0, #0
  3b387c:	447b      	add	r3, pc
  3b387e:	589a      	ldr	r2, [r3, r2]
  3b3880:	1c13      	adds	r3, r2, #0
  3b3882:	3308      	adds	r3, #8
  3b3884:	6003      	str	r3, [r0, #0]
  3b3886:	2380      	movs	r3, #128
  3b3888:	005b      	lsls	r3, r3, #1
  3b388a:	3244      	adds	r2, #68
  3b388c:	50c2      	str	r2, [r0, r3]
  3b388e:	238a      	movs	r3, #138
  3b3890:	005b      	lsls	r3, r3, #1
  3b3892:	18c0      	adds	r0, r0, r3
  3b3894:	238c      	movs	r3, #140
  3b3896:	005b      	lsls	r3, r3, #1
  3b3898:	58e3      	ldr	r3, [r4, r3]
  3b389a:	2b00      	cmp	r3, #0
  3b389c:	dd19      	ble.n	3b38d2 <_ZN6MenuFXD2Ev+0x5e>
  3b389e:	238c      	movs	r3, #140
  3b38a0:	005b      	lsls	r3, r3, #1
  3b38a2:	2200      	movs	r2, #0
  3b38a4:	50e2      	str	r2, [r4, r3]
  3b38a6:	2100      	movs	r1, #0
  3b38a8:	f7fd f9a6 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b38ac:	2384      	movs	r3, #132
  3b38ae:	005b      	lsls	r3, r3, #1
  3b38b0:	58e3      	ldr	r3, [r4, r3]
  3b38b2:	1d60      	adds	r0, r4, #5
  3b38b4:	30ff      	adds	r0, #255
  3b38b6:	2b00      	cmp	r3, #0
  3b38b8:	dd16      	ble.n	3b38e8 <_ZN6MenuFXD2Ev+0x74>
  3b38ba:	2384      	movs	r3, #132
  3b38bc:	005b      	lsls	r3, r3, #1
  3b38be:	2200      	movs	r2, #0
  3b38c0:	50e2      	str	r2, [r4, r3]
  3b38c2:	2100      	movs	r1, #0
  3b38c4:	f7fd f998 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b38c8:	1c20      	adds	r0, r4, #0
  3b38ca:	f7ff f9ab 	bl	3b2c24 <_ZN8RenderFXD2Ev>
  3b38ce:	1c20      	adds	r0, r4, #0
  3b38d0:	bd70      	pop	{r4, r5, r6, pc}
  3b38d2:	2b00      	cmp	r3, #0
  3b38d4:	dae3      	bge.n	3b389e <_ZN6MenuFXD2Ev+0x2a>
  3b38d6:	009a      	lsls	r2, r3, #2
  3b38d8:	2500      	movs	r5, #0
  3b38da:	6801      	ldr	r1, [r0, #0]
  3b38dc:	3301      	adds	r3, #1
  3b38de:	508d      	str	r5, [r1, r2]
  3b38e0:	3204      	adds	r2, #4
  3b38e2:	2b00      	cmp	r3, #0
  3b38e4:	d1f9      	bne.n	3b38da <_ZN6MenuFXD2Ev+0x66>
  3b38e6:	e7da      	b.n	3b389e <_ZN6MenuFXD2Ev+0x2a>
  3b38e8:	2b00      	cmp	r3, #0
  3b38ea:	dae6      	bge.n	3b38ba <_ZN6MenuFXD2Ev+0x46>
  3b38ec:	009a      	lsls	r2, r3, #2
  3b38ee:	2500      	movs	r5, #0
  3b38f0:	6801      	ldr	r1, [r0, #0]
  3b38f2:	3301      	adds	r3, #1
  3b38f4:	508d      	str	r5, [r1, r2]
  3b38f6:	3204      	adds	r2, #4
  3b38f8:	2b00      	cmp	r3, #0
  3b38fa:	d1f9      	bne.n	3b38f0 <_ZN6MenuFXD2Ev+0x7c>
  3b38fc:	e7dd      	b.n	3b38ba <_ZN6MenuFXD2Ev+0x46>
  3b38fe:	46c0      	nop			(mov r8, r8)
  3b3900:	002c0308 	.word	0x002c0308
  3b3904:	00001c50 	.word	0x00001c50
