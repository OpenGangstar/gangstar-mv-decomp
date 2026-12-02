/* _ZN4ItemD1Ev
 * Item::~Item()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53631
 * Address: 0x00322a55  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53631
 * Status: analysis listing
 */

00322a54 <_ZN4ItemD1Ev>:
  322a54:	b510      	push	{r4, lr}
  322a56:	4b07      	ldr	r3, [pc, #28]	(322a74 <_ZN4ItemD1Ev+0x20>)
  322a58:	4a07      	ldr	r2, [pc, #28]	(322a78 <_ZN4ItemD1Ev+0x24>)
  322a5a:	1c04      	adds	r4, r0, #0
  322a5c:	447b      	add	r3, pc
  322a5e:	589a      	ldr	r2, [r3, r2]
  322a60:	3208      	adds	r2, #8
  322a62:	6002      	str	r2, [r0, #0]
  322a64:	f7ff ff66 	bl	322934 <_ZN4Item13dropSceneNodeEv>
  322a68:	1c20      	adds	r0, r4, #0
  322a6a:	f00d f90d 	bl	32fc88 <_ZN14TransformationD2Ev>
  322a6e:	1c20      	adds	r0, r4, #0
  322a70:	bd10      	pop	{r4, pc}
  322a72:	46c0      	nop			(mov r8, r8)
  322a74:	00351128 	.word	0x00351128
  322a78:	00003158 	.word	0x00003158
