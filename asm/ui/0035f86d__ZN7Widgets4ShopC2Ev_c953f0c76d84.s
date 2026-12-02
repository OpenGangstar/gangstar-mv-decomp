/* _ZN7Widgets4ShopC2Ev
 * Widgets::Shop::Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70613
 * Address: 0x0035f86d  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70613
 * Status: analysis listing
 */

0035f86c <_ZN7Widgets4ShopC2Ev>:
  35f86c:	b570      	push	{r4, r5, r6, lr}
  35f86e:	4d0f      	ldr	r5, [pc, #60]	(35f8ac <_ZN7Widgets4ShopC2Ev+0x40>)
  35f870:	490f      	ldr	r1, [pc, #60]	(35f8b0 <_ZN7Widgets4ShopC2Ev+0x44>)
  35f872:	1c04      	adds	r4, r0, #0
  35f874:	447d      	add	r5, pc
  35f876:	1869      	adds	r1, r5, r1
  35f878:	f7ff fe3c 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f87c:	4b0d      	ldr	r3, [pc, #52]	(35f8b4 <_ZN7Widgets4ShopC2Ev+0x48>)
  35f87e:	2001      	movs	r0, #1
  35f880:	2200      	movs	r2, #0
  35f882:	58eb      	ldr	r3, [r5, r3]
  35f884:	4240      	negs	r0, r0
  35f886:	2100      	movs	r1, #0
  35f888:	3308      	adds	r3, #8
  35f88a:	6023      	str	r3, [r4, #0]
  35f88c:	1c23      	adds	r3, r4, #0
  35f88e:	3314      	adds	r3, #20
  35f890:	320c      	adds	r2, #12
  35f892:	6018      	str	r0, [r3, #0]
  35f894:	6059      	str	r1, [r3, #4]
  35f896:	6099      	str	r1, [r3, #8]
  35f898:	330c      	adds	r3, #12
  35f89a:	2a30      	cmp	r2, #48
  35f89c:	d1f8      	bne.n	35f890 <_ZN7Widgets4ShopC2Ev+0x24>
  35f89e:	2382      	movs	r3, #130
  35f8a0:	015b      	lsls	r3, r3, #5
  35f8a2:	6460      	str	r0, [r4, #68]
  35f8a4:	64a3      	str	r3, [r4, #72]
  35f8a6:	1c20      	adds	r0, r4, #0
  35f8a8:	bd70      	pop	{r4, r5, r6, pc}
  35f8aa:	46c0      	nop			(mov r8, r8)
  35f8ac:	00314310 	.word	0x00314310
  35f8b0:	fff504f0 	.word	0xfff504f0
  35f8b4:	00002a00 	.word	0x00002a00
