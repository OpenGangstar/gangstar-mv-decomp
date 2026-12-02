/* _ZN4CashC1EP7ASpriteiiiii
 * Cash::Cash(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56112
 * Address: 0x002b9ba9  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56112
 * Status: analysis listing
 */

002b9ba8 <_ZN4CashC1EP7ASpriteiiiii>:
  2b9ba8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b9baa:	1c16      	adds	r6, r2, #0
  2b9bac:	1c1f      	adds	r7, r3, #0
  2b9bae:	2242      	movs	r2, #66
  2b9bb0:	2301      	movs	r3, #1
  2b9bb2:	4d15      	ldr	r5, [pc, #84]	(2b9c08 <_ZN4CashC1EP7ASpriteiiiii+0x60>)
  2b9bb4:	1c04      	adds	r4, r0, #0
  2b9bb6:	f000 fdf9 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b9bba:	4b14      	ldr	r3, [pc, #80]	(2b9c0c <_ZN4CashC1EP7ASpriteiiiii+0x64>)
  2b9bbc:	447d      	add	r5, pc
  2b9bbe:	2101      	movs	r1, #1
  2b9bc0:	58eb      	ldr	r3, [r5, r3]
  2b9bc2:	66e6      	str	r6, [r4, #108]
  2b9bc4:	6727      	str	r7, [r4, #112]
  2b9bc6:	1c1a      	adds	r2, r3, #0
  2b9bc8:	3208      	adds	r2, #8
  2b9bca:	6022      	str	r2, [r4, #0]
  2b9bcc:	324c      	adds	r2, #76
  2b9bce:	6062      	str	r2, [r4, #4]
  2b9bd0:	2241      	movs	r2, #65
  2b9bd2:	65e2      	str	r2, [r4, #92]
  2b9bd4:	224c      	movs	r2, #76
  2b9bd6:	6622      	str	r2, [r4, #96]
  2b9bd8:	224d      	movs	r2, #77
  2b9bda:	6662      	str	r2, [r4, #100]
  2b9bdc:	2201      	movs	r2, #1
  2b9bde:	4252      	negs	r2, r2
  2b9be0:	3370      	adds	r3, #112
  2b9be2:	66a2      	str	r2, [r4, #104]
  2b9be4:	2274      	movs	r2, #116
  2b9be6:	60a3      	str	r3, [r4, #8]
  2b9be8:	54a1      	strb	r1, [r4, r2]
  2b9bea:	2300      	movs	r3, #0
  2b9bec:	2275      	movs	r2, #117
  2b9bee:	54a3      	strb	r3, [r4, r2]
  2b9bf0:	228c      	movs	r2, #140
  2b9bf2:	65a3      	str	r3, [r4, #88]
  2b9bf4:	54a3      	strb	r3, [r4, r2]
  2b9bf6:	9b06      	ldr	r3, [sp, #24]
  2b9bf8:	1c20      	adds	r0, r4, #0
  2b9bfa:	63a3      	str	r3, [r4, #56]
  2b9bfc:	9b07      	ldr	r3, [sp, #28]
  2b9bfe:	63e3      	str	r3, [r4, #60]
  2b9c00:	9b08      	ldr	r3, [sp, #32]
  2b9c02:	6363      	str	r3, [r4, #52]
  2b9c04:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b9c06:	46c0      	nop			(mov r8, r8)
  2b9c08:	003b9fc8 	.word	0x003b9fc8
  2b9c0c:	00001f3c 	.word	0x00001f3c
