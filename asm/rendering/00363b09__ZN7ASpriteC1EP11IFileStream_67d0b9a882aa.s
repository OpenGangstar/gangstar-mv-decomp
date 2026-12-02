/* _ZN7ASpriteC1EP11IFileStream
 * ASprite::ASprite(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62629
 * Address: 0x00363b09  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62629
 * Status: analysis listing
 */

00363b08 <_ZN7ASpriteC1EP11IFileStream>:
  363b08:	b5f0      	push	{r4, r5, r6, r7, lr}
  363b0a:	4e23      	ldr	r6, [pc, #140]	(363b98 <_ZN7ASpriteC1EP11IFileStream+0x90>)
  363b0c:	4b23      	ldr	r3, [pc, #140]	(363b9c <_ZN7ASpriteC1EP11IFileStream+0x94>)
  363b0e:	1c0d      	adds	r5, r1, #0
  363b10:	447e      	add	r6, pc
  363b12:	58f3      	ldr	r3, [r6, r3]
  363b14:	2120      	movs	r1, #32
  363b16:	2201      	movs	r2, #1
  363b18:	3308      	adds	r3, #8
  363b1a:	6003      	str	r3, [r0, #0]
  363b1c:	2300      	movs	r3, #0
  363b1e:	5443      	strb	r3, [r0, r1]
  363b20:	6043      	str	r3, [r0, #4]
  363b22:	60c3      	str	r3, [r0, #12]
  363b24:	6243      	str	r3, [r0, #36]
  363b26:	6283      	str	r3, [r0, #40]
  363b28:	2301      	movs	r3, #1
  363b2a:	425b      	negs	r3, r3
  363b2c:	2121      	movs	r1, #33
  363b2e:	7202      	strb	r2, [r0, #8]
  363b30:	5442      	strb	r2, [r0, r1]
  363b32:	62c3      	str	r3, [r0, #44]
  363b34:	6303      	str	r3, [r0, #48]
  363b36:	682b      	ldr	r3, [r5, #0]
  363b38:	b083      	sub	sp, #12
  363b3a:	1c04      	adds	r4, r0, #0
  363b3c:	6a1b      	ldr	r3, [r3, #32]
  363b3e:	1c28      	adds	r0, r5, #0
  363b40:	4798      	blx	r3
  363b42:	682b      	ldr	r3, [r5, #0]
  363b44:	9000      	str	r0, [sp, #0]
  363b46:	9101      	str	r1, [sp, #4]
  363b48:	1c28      	adds	r0, r5, #0
  363b4a:	69d9      	ldr	r1, [r3, #28]
  363b4c:	2200      	movs	r2, #0
  363b4e:	2300      	movs	r3, #0
  363b50:	4788      	blx	r1
  363b52:	682b      	ldr	r3, [r5, #0]
  363b54:	1c28      	adds	r0, r5, #0
  363b56:	689b      	ldr	r3, [r3, #8]
  363b58:	4798      	blx	r3
  363b5a:	4911      	ldr	r1, [pc, #68]	(363ba0 <_ZN7ASpriteC1EP11IFileStream+0x98>)
  363b5c:	4a11      	ldr	r2, [pc, #68]	(363ba4 <_ZN7ASpriteC1EP11IFileStream+0x9c>)
  363b5e:	2302      	movs	r3, #2
  363b60:	1871      	adds	r1, r6, r1
  363b62:	f71d fcdd 	bl	281520 <_Z11CustomAllocjPKcii>
  363b66:	682b      	ldr	r3, [r5, #0]
  363b68:	1c06      	adds	r6, r0, #0
  363b6a:	1c28      	adds	r0, r5, #0
  363b6c:	695f      	ldr	r7, [r3, #20]
  363b6e:	689b      	ldr	r3, [r3, #8]
  363b70:	4798      	blx	r3
  363b72:	1c02      	adds	r2, r0, #0
  363b74:	1c0b      	adds	r3, r1, #0
  363b76:	1c28      	adds	r0, r5, #0
  363b78:	1c31      	adds	r1, r6, #0
  363b7a:	47b8      	blx	r7
  363b7c:	682b      	ldr	r3, [r5, #0]
  363b7e:	1c28      	adds	r0, r5, #0
  363b80:	69d9      	ldr	r1, [r3, #28]
  363b82:	9a00      	ldr	r2, [sp, #0]
  363b84:	9b01      	ldr	r3, [sp, #4]
  363b86:	4788      	blx	r1
  363b88:	1c20      	adds	r0, r4, #0
  363b8a:	1c31      	adds	r1, r6, #0
  363b8c:	f7ff ff64 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  363b90:	b003      	add	sp, #12
  363b92:	1c20      	adds	r0, r4, #0
  363b94:	bdf0      	pop	{r4, r5, r6, r7, pc}
  363b96:	46c0      	nop			(mov r8, r8)
  363b98:	00310074 	.word	0x00310074
  363b9c:	00000b08 	.word	0x00000b08
  363ba0:	fff510c8 	.word	0xfff510c8
  363ba4:	0000015b 	.word	0x0000015b
