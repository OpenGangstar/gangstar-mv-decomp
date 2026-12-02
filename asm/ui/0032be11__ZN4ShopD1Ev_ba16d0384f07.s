/* _ZN4ShopD1Ev
 * Shop::~Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67720
 * Address: 0x0032be11  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67720
 * Status: analysis listing
 */

0032be10 <_ZN4ShopD1Ev>:
  32be10:	b510      	push	{r4, lr}
  32be12:	4b0b      	ldr	r3, [pc, #44]	(32be40 <_ZN4ShopD1Ev+0x30>)
  32be14:	4a0b      	ldr	r2, [pc, #44]	(32be44 <_ZN4ShopD1Ev+0x34>)
  32be16:	1c04      	adds	r4, r0, #0
  32be18:	447b      	add	r3, pc
  32be1a:	589a      	ldr	r2, [r3, r2]
  32be1c:	3208      	adds	r2, #8
  32be1e:	6002      	str	r2, [r0, #0]
  32be20:	4a09      	ldr	r2, [pc, #36]	(32be48 <_ZN4ShopD1Ev+0x38>)
  32be22:	589b      	ldr	r3, [r3, r2]
  32be24:	681a      	ldr	r2, [r3, #0]
  32be26:	239c      	movs	r3, #156
  32be28:	58d0      	ldr	r0, [r2, r3]
  32be2a:	2800      	cmp	r0, #0
  32be2c:	d002      	beq.n	32be34 <_ZN4ShopD1Ev+0x24>
  32be2e:	1c21      	adds	r1, r4, #0
  32be30:	f78f febe 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32be34:	1c20      	adds	r0, r4, #0
  32be36:	f7f1 ffe9 	bl	31de0c <_ZN10CheckpointD2Ev>
  32be3a:	1c20      	adds	r0, r4, #0
  32be3c:	bd10      	pop	{r4, pc}
  32be3e:	46c0      	nop			(mov r8, r8)
  32be40:	00347d6c 	.word	0x00347d6c
  32be44:	0000362c 	.word	0x0000362c
  32be48:	000034a4 	.word	0x000034a4
