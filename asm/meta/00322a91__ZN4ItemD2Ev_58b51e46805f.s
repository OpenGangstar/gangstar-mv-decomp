/* _ZN4ItemD2Ev
 * Item::~Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58476
 * Address: 0x00322a91  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58476
 * Status: analysis listing
 */

00322a90 <_ZN4ItemD2Ev>:
  322a90:	b510      	push	{r4, lr}
  322a92:	4b07      	ldr	r3, [pc, #28]	(322ab0 <_ZN4ItemD2Ev+0x20>)
  322a94:	4a07      	ldr	r2, [pc, #28]	(322ab4 <_ZN4ItemD2Ev+0x24>)
  322a96:	1c04      	adds	r4, r0, #0
  322a98:	447b      	add	r3, pc
  322a9a:	589a      	ldr	r2, [r3, r2]
  322a9c:	3208      	adds	r2, #8
  322a9e:	6002      	str	r2, [r0, #0]
  322aa0:	f7ff ff48 	bl	322934 <_ZN4Item13dropSceneNodeEv>
  322aa4:	1c20      	adds	r0, r4, #0
  322aa6:	f00d f8ef 	bl	32fc88 <_ZN14TransformationD2Ev>
  322aaa:	1c20      	adds	r0, r4, #0
  322aac:	bd10      	pop	{r4, pc}
  322aae:	46c0      	nop			(mov r8, r8)
  322ab0:	003510ec 	.word	0x003510ec
  322ab4:	00003158 	.word	0x00003158
