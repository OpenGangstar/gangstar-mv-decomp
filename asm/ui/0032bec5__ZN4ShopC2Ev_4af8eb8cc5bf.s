/* _ZN4ShopC2Ev
 * Shop::Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54428
 * Address: 0x0032bec5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54428
 * Status: analysis listing
 */

0032bec4 <_ZN4ShopC2Ev>:
  32bec4:	b570      	push	{r4, r5, r6, lr}
  32bec6:	4d07      	ldr	r5, [pc, #28]	(32bee4 <_ZN4ShopC2Ev+0x20>)
  32bec8:	1c04      	adds	r4, r0, #0
  32beca:	f7f1 ffc7 	bl	31de5c <_ZN10CheckpointC2Ev>
  32bece:	4b06      	ldr	r3, [pc, #24]	(32bee8 <_ZN4ShopC2Ev+0x24>)
  32bed0:	447d      	add	r5, pc
  32bed2:	2200      	movs	r2, #0
  32bed4:	58eb      	ldr	r3, [r5, r3]
  32bed6:	1c20      	adds	r0, r4, #0
  32bed8:	3308      	adds	r3, #8
  32beda:	6023      	str	r3, [r4, #0]
  32bedc:	2360      	movs	r3, #96
  32bede:	54e2      	strb	r2, [r4, r3]
  32bee0:	bd70      	pop	{r4, r5, r6, pc}
  32bee2:	46c0      	nop			(mov r8, r8)
  32bee4:	00347cb4 	.word	0x00347cb4
  32bee8:	0000362c 	.word	0x0000362c
