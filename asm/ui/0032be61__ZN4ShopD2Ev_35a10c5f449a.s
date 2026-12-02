/* _ZN4ShopD2Ev
 * Shop::~Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52580
 * Address: 0x0032be61  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52580
 * Status: analysis listing
 */

0032be60 <_ZN4ShopD2Ev>:
  32be60:	b510      	push	{r4, lr}
  32be62:	4b0b      	ldr	r3, [pc, #44]	(32be90 <_ZN4ShopD2Ev+0x30>)
  32be64:	4a0b      	ldr	r2, [pc, #44]	(32be94 <_ZN4ShopD2Ev+0x34>)
  32be66:	1c04      	adds	r4, r0, #0
  32be68:	447b      	add	r3, pc
  32be6a:	589a      	ldr	r2, [r3, r2]
  32be6c:	3208      	adds	r2, #8
  32be6e:	6002      	str	r2, [r0, #0]
  32be70:	4a09      	ldr	r2, [pc, #36]	(32be98 <_ZN4ShopD2Ev+0x38>)
  32be72:	589b      	ldr	r3, [r3, r2]
  32be74:	681a      	ldr	r2, [r3, #0]
  32be76:	239c      	movs	r3, #156
  32be78:	58d0      	ldr	r0, [r2, r3]
  32be7a:	2800      	cmp	r0, #0
  32be7c:	d002      	beq.n	32be84 <_ZN4ShopD2Ev+0x24>
  32be7e:	1c21      	adds	r1, r4, #0
  32be80:	f78f fe96 	bl	2bbbb0 <_ZN7MiniMap24deregisterForMapTrackingEP11LevelObject>
  32be84:	1c20      	adds	r0, r4, #0
  32be86:	f7f1 ffc1 	bl	31de0c <_ZN10CheckpointD2Ev>
  32be8a:	1c20      	adds	r0, r4, #0
  32be8c:	bd10      	pop	{r4, pc}
  32be8e:	46c0      	nop			(mov r8, r8)
  32be90:	00347d1c 	.word	0x00347d1c
  32be94:	0000362c 	.word	0x0000362c
  32be98:	000034a4 	.word	0x000034a4
