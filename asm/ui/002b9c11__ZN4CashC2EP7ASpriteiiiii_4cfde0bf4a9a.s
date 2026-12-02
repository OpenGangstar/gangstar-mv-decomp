/* _ZN4CashC2EP7ASpriteiiiii
 * Cash::Cash(ASprite*, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65018
 * Address: 0x002b9c11  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65018
 * Status: analysis listing
 */

002b9c10 <_ZN4CashC2EP7ASpriteiiiii>:
  2b9c10:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b9c12:	1c16      	adds	r6, r2, #0
  2b9c14:	1c1f      	adds	r7, r3, #0
  2b9c16:	2242      	movs	r2, #66
  2b9c18:	2301      	movs	r3, #1
  2b9c1a:	4d15      	ldr	r5, [pc, #84]	(2b9c70 <_ZN4CashC2EP7ASpriteiiiii+0x60>)
  2b9c1c:	1c04      	adds	r4, r0, #0
  2b9c1e:	f000 fdc5 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b9c22:	4b14      	ldr	r3, [pc, #80]	(2b9c74 <_ZN4CashC2EP7ASpriteiiiii+0x64>)
  2b9c24:	447d      	add	r5, pc
  2b9c26:	2101      	movs	r1, #1
  2b9c28:	58eb      	ldr	r3, [r5, r3]
  2b9c2a:	66e6      	str	r6, [r4, #108]
  2b9c2c:	6727      	str	r7, [r4, #112]
  2b9c2e:	1c1a      	adds	r2, r3, #0
  2b9c30:	3208      	adds	r2, #8
  2b9c32:	6022      	str	r2, [r4, #0]
  2b9c34:	324c      	adds	r2, #76
  2b9c36:	6062      	str	r2, [r4, #4]
  2b9c38:	2241      	movs	r2, #65
  2b9c3a:	65e2      	str	r2, [r4, #92]
  2b9c3c:	224c      	movs	r2, #76
  2b9c3e:	6622      	str	r2, [r4, #96]
  2b9c40:	224d      	movs	r2, #77
  2b9c42:	6662      	str	r2, [r4, #100]
  2b9c44:	2201      	movs	r2, #1
  2b9c46:	4252      	negs	r2, r2
  2b9c48:	3370      	adds	r3, #112
  2b9c4a:	66a2      	str	r2, [r4, #104]
  2b9c4c:	2274      	movs	r2, #116
  2b9c4e:	60a3      	str	r3, [r4, #8]
  2b9c50:	54a1      	strb	r1, [r4, r2]
  2b9c52:	2300      	movs	r3, #0
  2b9c54:	2275      	movs	r2, #117
  2b9c56:	54a3      	strb	r3, [r4, r2]
  2b9c58:	228c      	movs	r2, #140
  2b9c5a:	65a3      	str	r3, [r4, #88]
  2b9c5c:	54a3      	strb	r3, [r4, r2]
  2b9c5e:	9b06      	ldr	r3, [sp, #24]
  2b9c60:	1c20      	adds	r0, r4, #0
  2b9c62:	63a3      	str	r3, [r4, #56]
  2b9c64:	9b07      	ldr	r3, [sp, #28]
  2b9c66:	63e3      	str	r3, [r4, #60]
  2b9c68:	9b08      	ldr	r3, [sp, #32]
  2b9c6a:	6363      	str	r3, [r4, #52]
  2b9c6c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b9c6e:	46c0      	nop			(mov r8, r8)
  2b9c70:	003b9f60 	.word	0x003b9f60
  2b9c74:	00001f3c 	.word	0x00001f3c
