/* _ZN7Widgets4ShopC1Ev
 * Widgets::Shop::Shop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61818
 * Address: 0x0035f821  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61818
 * Status: analysis listing
 */

0035f820 <_ZN7Widgets4ShopC1Ev>:
  35f820:	b570      	push	{r4, r5, r6, lr}
  35f822:	4d0f      	ldr	r5, [pc, #60]	(35f860 <_ZN7Widgets4ShopC1Ev+0x40>)
  35f824:	490f      	ldr	r1, [pc, #60]	(35f864 <_ZN7Widgets4ShopC1Ev+0x44>)
  35f826:	1c04      	adds	r4, r0, #0
  35f828:	447d      	add	r5, pc
  35f82a:	1869      	adds	r1, r5, r1
  35f82c:	f7ff fe62 	bl	35f4f4 <_ZN10MenuWidgetC2EPKc>
  35f830:	4b0d      	ldr	r3, [pc, #52]	(35f868 <_ZN7Widgets4ShopC1Ev+0x48>)
  35f832:	2001      	movs	r0, #1
  35f834:	2200      	movs	r2, #0
  35f836:	58eb      	ldr	r3, [r5, r3]
  35f838:	4240      	negs	r0, r0
  35f83a:	2100      	movs	r1, #0
  35f83c:	3308      	adds	r3, #8
  35f83e:	6023      	str	r3, [r4, #0]
  35f840:	1c23      	adds	r3, r4, #0
  35f842:	3314      	adds	r3, #20
  35f844:	320c      	adds	r2, #12
  35f846:	6018      	str	r0, [r3, #0]
  35f848:	6059      	str	r1, [r3, #4]
  35f84a:	6099      	str	r1, [r3, #8]
  35f84c:	330c      	adds	r3, #12
  35f84e:	2a30      	cmp	r2, #48
  35f850:	d1f8      	bne.n	35f844 <_ZN7Widgets4ShopC1Ev+0x24>
  35f852:	2382      	movs	r3, #130
  35f854:	015b      	lsls	r3, r3, #5
  35f856:	6460      	str	r0, [r4, #68]
  35f858:	64a3      	str	r3, [r4, #72]
  35f85a:	1c20      	adds	r0, r4, #0
  35f85c:	bd70      	pop	{r4, r5, r6, pc}
  35f85e:	46c0      	nop			(mov r8, r8)
  35f860:	0031435c 	.word	0x0031435c
  35f864:	fff504f0 	.word	0xfff504f0
  35f868:	00002a00 	.word	0x00002a00
