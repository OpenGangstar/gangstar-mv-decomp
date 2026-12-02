/* _ZN4ItemC1Ev
 * Item::Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71597
 * Address: 0x00322ab9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71597
 * Status: analysis listing
 */

00322ab8 <_ZN4ItemC1Ev>:
  322ab8:	b570      	push	{r4, r5, r6, lr}
  322aba:	4d0d      	ldr	r5, [pc, #52]	(322af0 <_ZN4ItemC1Ev+0x38>)
  322abc:	1c04      	adds	r4, r0, #0
  322abe:	f00d f90d 	bl	32fcdc <_ZN14TransformationC2Ev>
  322ac2:	4b0c      	ldr	r3, [pc, #48]	(322af4 <_ZN4ItemC1Ev+0x3c>)
  322ac4:	447d      	add	r5, pc
  322ac6:	2200      	movs	r2, #0
  322ac8:	58eb      	ldr	r3, [r5, r3]
  322aca:	2160      	movs	r1, #96
  322acc:	5262      	strh	r2, [r4, r1]
  322ace:	3308      	adds	r3, #8
  322ad0:	6023      	str	r3, [r4, #0]
  322ad2:	2301      	movs	r3, #1
  322ad4:	425b      	negs	r3, r3
  322ad6:	64e2      	str	r2, [r4, #76]
  322ad8:	6562      	str	r2, [r4, #84]
  322ada:	65e2      	str	r2, [r4, #92]
  322adc:	2262      	movs	r2, #98
  322ade:	52a3      	strh	r3, [r4, r2]
  322ae0:	2100      	movs	r1, #0
  322ae2:	2264      	movs	r2, #100
  322ae4:	1c20      	adds	r0, r4, #0
  322ae6:	6523      	str	r3, [r4, #80]
  322ae8:	65a3      	str	r3, [r4, #88]
  322aea:	54a1      	strb	r1, [r4, r2]
  322aec:	66a3      	str	r3, [r4, #104]
  322aee:	bd70      	pop	{r4, r5, r6, pc}
  322af0:	003510c0 	.word	0x003510c0
  322af4:	00003158 	.word	0x00003158
