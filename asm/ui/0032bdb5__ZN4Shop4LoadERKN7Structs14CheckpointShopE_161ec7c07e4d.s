/* _ZN4Shop4LoadERKN7Structs14CheckpointShopE
 * Shop::Load(Structs::CheckpointShop const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68272
 * Address: 0x0032bdb5  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68272
 * Status: analysis listing
 */

0032bdb4 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE>:
  32bdb4:	b570      	push	{r4, r5, r6, lr}
  32bdb6:	1c0e      	adds	r6, r1, #0
  32bdb8:	1c05      	adds	r5, r0, #0
  32bdba:	f7f1 ffd9 	bl	31dd70 <_ZN10Checkpoint4LoadERKN7Structs10CheckpointE>
  32bdbe:	6d33      	ldr	r3, [r6, #80]
  32bdc0:	4c0f      	ldr	r4, [pc, #60]	(32be00 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x4c>)
  32bdc2:	64eb      	str	r3, [r5, #76]
  32bdc4:	4b0f      	ldr	r3, [pc, #60]	(32be04 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x50>)
  32bdc6:	447c      	add	r4, pc
  32bdc8:	58e3      	ldr	r3, [r4, r3]
  32bdca:	681a      	ldr	r2, [r3, #0]
  32bdcc:	239c      	movs	r3, #156
  32bdce:	58d0      	ldr	r0, [r2, r3]
  32bdd0:	2800      	cmp	r0, #0
  32bdd2:	d003      	beq.n	32bddc <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x28>
  32bdd4:	1c29      	adds	r1, r5, #0
  32bdd6:	2200      	movs	r2, #0
  32bdd8:	f78f ff74 	bl	2bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>
  32bddc:	1c28      	adds	r0, r5, #0
  32bdde:	f775 ff5f 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32bde2:	2834      	cmp	r0, #52
  32bde4:	d002      	beq.n	32bdec <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x38>
  32bde6:	2836      	cmp	r0, #54
  32bde8:	d008      	beq.n	32bdfc <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x48>
  32bdea:	bd70      	pop	{r4, r5, r6, pc}
  32bdec:	4b06      	ldr	r3, [pc, #24]	(32be08 <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x54>)
  32bdee:	58e3      	ldr	r3, [r4, r3]
  32bdf0:	681a      	ldr	r2, [r3, #0]
  32bdf2:	65ea      	str	r2, [r5, #92]
  32bdf4:	681a      	ldr	r2, [r3, #0]
  32bdf6:	3201      	adds	r2, #1
  32bdf8:	601a      	str	r2, [r3, #0]
  32bdfa:	e7f6      	b.n	32bdea <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x36>
  32bdfc:	4b03      	ldr	r3, [pc, #12]	(32be0c <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x58>)
  32bdfe:	e7f6      	b.n	32bdee <_ZN4Shop4LoadERKN7Structs14CheckpointShopE+0x3a>
  32be00:	00347dbe 	.word	0x00347dbe
  32be04:	000034a4 	.word	0x000034a4
  32be08:	000033f8 	.word	0x000033f8
  32be0c:	00000ae4 	.word	0x00000ae4
