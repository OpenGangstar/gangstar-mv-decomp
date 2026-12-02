/* _ZNK11MenuManager12getTextWidthENS_5eTextE
 * MenuManager::getTextWidth(MenuManager::eText) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47204
 * Address: 0x00354cf1  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47204
 * Status: analysis listing
 */

00354cf0 <_ZNK11MenuManager12getTextWidthENS_5eTextE>:
  354cf0:	b5f0      	push	{r4, r5, r6, r7, lr}
  354cf2:	4657      	mov	r7, sl
  354cf4:	4646      	mov	r6, r8
  354cf6:	b4c0      	push	{r6, r7}
  354cf8:	4c20      	ldr	r4, [pc, #128]	(354d7c <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x8c>)
  354cfa:	4a21      	ldr	r2, [pc, #132]	(354d80 <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x90>)
  354cfc:	b08b      	sub	sp, #44
  354cfe:	447c      	add	r4, pc
  354d00:	58a3      	ldr	r3, [r4, r2]
  354d02:	315e      	adds	r1, #94
  354d04:	0089      	lsls	r1, r1, #2
  354d06:	681b      	ldr	r3, [r3, #0]
  354d08:	4690      	mov	r8, r2
  354d0a:	9309      	str	r3, [sp, #36]
  354d0c:	580e      	ldr	r6, [r1, r0]
  354d0e:	2e00      	cmp	r6, #0
  354d10:	d02e      	beq.n	354d70 <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x80>
  354d12:	ad01      	add	r5, sp, #4
  354d14:	2300      	movs	r3, #0
  354d16:	702b      	strb	r3, [r5, #0]
  354d18:	706b      	strb	r3, [r5, #1]
  354d1a:	6833      	ldr	r3, [r6, #0]
  354d1c:	4919      	ldr	r1, [pc, #100]	(354d84 <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x94>)
  354d1e:	af04      	add	r7, sp, #16
  354d20:	6a1b      	ldr	r3, [r3, #32]
  354d22:	1861      	adds	r1, r4, r1
  354d24:	1c38      	adds	r0, r7, #0
  354d26:	469a      	mov	sl, r3
  354d28:	f7ff ffbc 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  354d2c:	1c30      	adds	r0, r6, #0
  354d2e:	1c39      	adds	r1, r7, #0
  354d30:	1c2a      	adds	r2, r5, #0
  354d32:	47d0      	blx	sl
  354d34:	2300      	movs	r3, #0
  354d36:	56fb      	ldrsb	r3, [r7, r3]
  354d38:	3301      	adds	r3, #1
  354d3a:	d014      	beq.n	354d66 <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x76>
  354d3c:	1c28      	adds	r0, r5, #0
  354d3e:	f050 ff53 	bl	3a5be8 <_ZNK7gameswf8as_value9to_numberEv>
  354d42:	f72a e880 	blx	27ee44 <_stack+0x1fee44>
  354d46:	1c06      	adds	r6, r0, #0
  354d48:	1c28      	adds	r0, r5, #0
  354d4a:	f050 fc4d 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  354d4e:	4642      	mov	r2, r8
  354d50:	58a3      	ldr	r3, [r4, r2]
  354d52:	9a09      	ldr	r2, [sp, #36]
  354d54:	1c30      	adds	r0, r6, #0
  354d56:	681b      	ldr	r3, [r3, #0]
  354d58:	429a      	cmp	r2, r3
  354d5a:	d10c      	bne.n	354d76 <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x86>
  354d5c:	b00b      	add	sp, #44
  354d5e:	bc0c      	pop	{r2, r3}
  354d60:	4690      	mov	r8, r2
  354d62:	469a      	mov	sl, r3
  354d64:	bdf0      	pop	{r4, r5, r6, r7, pc}
  354d66:	68f8      	ldr	r0, [r7, #12]
  354d68:	68b9      	ldr	r1, [r7, #8]
  354d6a:	f022 fd7b 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  354d6e:	e7e5      	b.n	354d3c <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x4c>
  354d70:	2601      	movs	r6, #1
  354d72:	4276      	negs	r6, r6
  354d74:	e7eb      	b.n	354d4e <_ZNK11MenuManager12getTextWidthENS_5eTextE+0x5e>
  354d76:	f729 ed6c 	blx	27e850 <_stack+0x1fe850>
  354d7a:	46c0      	nop			(mov r8, r8)
  354d7c:	0031ee86 	.word	0x0031ee86
  354d80:	00002ec8 	.word	0x00002ec8
  354d84:	fff4f4f4 	.word	0xfff4f4f4
