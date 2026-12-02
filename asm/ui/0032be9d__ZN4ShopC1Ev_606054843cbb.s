/* _ZN4ShopC1Ev
 * Shop::Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51498
 * Address: 0x0032be9d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51498
 * Status: analysis listing
 */

0032be9c <_ZN4ShopC1Ev>:
  32be9c:	b570      	push	{r4, r5, r6, lr}
  32be9e:	4d07      	ldr	r5, [pc, #28]	(32bebc <_ZN4ShopC1Ev+0x20>)
  32bea0:	1c04      	adds	r4, r0, #0
  32bea2:	f7f1 ffdb 	bl	31de5c <_ZN10CheckpointC2Ev>
  32bea6:	4b06      	ldr	r3, [pc, #24]	(32bec0 <_ZN4ShopC1Ev+0x24>)
  32bea8:	447d      	add	r5, pc
  32beaa:	2200      	movs	r2, #0
  32beac:	58eb      	ldr	r3, [r5, r3]
  32beae:	1c20      	adds	r0, r4, #0
  32beb0:	3308      	adds	r3, #8
  32beb2:	6023      	str	r3, [r4, #0]
  32beb4:	2360      	movs	r3, #96
  32beb6:	54e2      	strb	r2, [r4, r3]
  32beb8:	bd70      	pop	{r4, r5, r6, pc}
  32beba:	46c0      	nop			(mov r8, r8)
  32bebc:	00347cdc 	.word	0x00347cdc
  32bec0:	0000362c 	.word	0x0000362c
