/* _ZN4ItemC2Ev
 * Item::Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53899
 * Address: 0x00322af9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53899
 * Status: analysis listing
 */

00322af8 <_ZN4ItemC2Ev>:
  322af8:	b570      	push	{r4, r5, r6, lr}
  322afa:	4d0d      	ldr	r5, [pc, #52]	(322b30 <_ZN4ItemC2Ev+0x38>)
  322afc:	1c04      	adds	r4, r0, #0
  322afe:	f00d f8ed 	bl	32fcdc <_ZN14TransformationC2Ev>
  322b02:	4b0c      	ldr	r3, [pc, #48]	(322b34 <_ZN4ItemC2Ev+0x3c>)
  322b04:	447d      	add	r5, pc
  322b06:	2200      	movs	r2, #0
  322b08:	58eb      	ldr	r3, [r5, r3]
  322b0a:	2160      	movs	r1, #96
  322b0c:	5262      	strh	r2, [r4, r1]
  322b0e:	3308      	adds	r3, #8
  322b10:	6023      	str	r3, [r4, #0]
  322b12:	2301      	movs	r3, #1
  322b14:	425b      	negs	r3, r3
  322b16:	64e2      	str	r2, [r4, #76]
  322b18:	6562      	str	r2, [r4, #84]
  322b1a:	65e2      	str	r2, [r4, #92]
  322b1c:	2262      	movs	r2, #98
  322b1e:	52a3      	strh	r3, [r4, r2]
  322b20:	2100      	movs	r1, #0
  322b22:	2264      	movs	r2, #100
  322b24:	1c20      	adds	r0, r4, #0
  322b26:	6523      	str	r3, [r4, #80]
  322b28:	65a3      	str	r3, [r4, #88]
  322b2a:	54a1      	strb	r1, [r4, r2]
  322b2c:	66a3      	str	r3, [r4, #104]
  322b2e:	bd70      	pop	{r4, r5, r6, pc}
  322b30:	00351080 	.word	0x00351080
  322b34:	00003158 	.word	0x00003158
