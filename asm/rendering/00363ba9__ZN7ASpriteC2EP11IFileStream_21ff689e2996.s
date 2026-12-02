/* _ZN7ASpriteC2EP11IFileStream
 * ASprite::ASprite(IFileStream*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70320
 * Address: 0x00363ba9  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70320
 * Status: analysis listing
 */

00363ba8 <_ZN7ASpriteC2EP11IFileStream>:
  363ba8:	b5f0      	push	{r4, r5, r6, r7, lr}
  363baa:	4e23      	ldr	r6, [pc, #140]	(363c38 <_ZN7ASpriteC2EP11IFileStream+0x90>)
  363bac:	4b23      	ldr	r3, [pc, #140]	(363c3c <_ZN7ASpriteC2EP11IFileStream+0x94>)
  363bae:	1c0d      	adds	r5, r1, #0
  363bb0:	447e      	add	r6, pc
  363bb2:	58f3      	ldr	r3, [r6, r3]
  363bb4:	2120      	movs	r1, #32
  363bb6:	2201      	movs	r2, #1
  363bb8:	3308      	adds	r3, #8
  363bba:	6003      	str	r3, [r0, #0]
  363bbc:	2300      	movs	r3, #0
  363bbe:	5443      	strb	r3, [r0, r1]
  363bc0:	6043      	str	r3, [r0, #4]
  363bc2:	60c3      	str	r3, [r0, #12]
  363bc4:	6243      	str	r3, [r0, #36]
  363bc6:	6283      	str	r3, [r0, #40]
  363bc8:	2301      	movs	r3, #1
  363bca:	425b      	negs	r3, r3
  363bcc:	2121      	movs	r1, #33
  363bce:	7202      	strb	r2, [r0, #8]
  363bd0:	5442      	strb	r2, [r0, r1]
  363bd2:	62c3      	str	r3, [r0, #44]
  363bd4:	6303      	str	r3, [r0, #48]
  363bd6:	682b      	ldr	r3, [r5, #0]
  363bd8:	b083      	sub	sp, #12
  363bda:	1c04      	adds	r4, r0, #0
  363bdc:	6a1b      	ldr	r3, [r3, #32]
  363bde:	1c28      	adds	r0, r5, #0
  363be0:	4798      	blx	r3
  363be2:	682b      	ldr	r3, [r5, #0]
  363be4:	9000      	str	r0, [sp, #0]
  363be6:	9101      	str	r1, [sp, #4]
  363be8:	1c28      	adds	r0, r5, #0
  363bea:	69d9      	ldr	r1, [r3, #28]
  363bec:	2200      	movs	r2, #0
  363bee:	2300      	movs	r3, #0
  363bf0:	4788      	blx	r1
  363bf2:	682b      	ldr	r3, [r5, #0]
  363bf4:	1c28      	adds	r0, r5, #0
  363bf6:	689b      	ldr	r3, [r3, #8]
  363bf8:	4798      	blx	r3
  363bfa:	4911      	ldr	r1, [pc, #68]	(363c40 <_ZN7ASpriteC2EP11IFileStream+0x98>)
  363bfc:	4a11      	ldr	r2, [pc, #68]	(363c44 <_ZN7ASpriteC2EP11IFileStream+0x9c>)
  363bfe:	2302      	movs	r3, #2
  363c00:	1871      	adds	r1, r6, r1
  363c02:	f71d fc8d 	bl	281520 <_Z11CustomAllocjPKcii>
  363c06:	682b      	ldr	r3, [r5, #0]
  363c08:	1c06      	adds	r6, r0, #0
  363c0a:	1c28      	adds	r0, r5, #0
  363c0c:	695f      	ldr	r7, [r3, #20]
  363c0e:	689b      	ldr	r3, [r3, #8]
  363c10:	4798      	blx	r3
  363c12:	1c02      	adds	r2, r0, #0
  363c14:	1c0b      	adds	r3, r1, #0
  363c16:	1c28      	adds	r0, r5, #0
  363c18:	1c31      	adds	r1, r6, #0
  363c1a:	47b8      	blx	r7
  363c1c:	682b      	ldr	r3, [r5, #0]
  363c1e:	1c28      	adds	r0, r5, #0
  363c20:	69d9      	ldr	r1, [r3, #28]
  363c22:	9a00      	ldr	r2, [sp, #0]
  363c24:	9b01      	ldr	r3, [sp, #4]
  363c26:	4788      	blx	r1
  363c28:	1c20      	adds	r0, r4, #0
  363c2a:	1c31      	adds	r1, r6, #0
  363c2c:	f7ff ff14 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  363c30:	b003      	add	sp, #12
  363c32:	1c20      	adds	r0, r4, #0
  363c34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  363c36:	46c0      	nop			(mov r8, r8)
  363c38:	0030ffd4 	.word	0x0030ffd4
  363c3c:	00000b08 	.word	0x00000b08
  363c40:	fff510c8 	.word	0xfff510c8
  363c44:	0000015b 	.word	0x0000015b
