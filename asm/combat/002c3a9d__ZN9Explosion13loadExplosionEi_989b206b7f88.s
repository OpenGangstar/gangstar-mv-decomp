/* _ZN9Explosion13loadExplosionEi
 * Explosion::loadExplosion(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52866
 * Address: 0x002c3a9d  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Explosion
 * Source file candidate: Explosion.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52866
 * Status: analysis listing
 */

002c3a9c <_ZN9Explosion13loadExplosionEi>:
  2c3a9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c3a9e:	465f      	mov	r7, fp
  2c3aa0:	4656      	mov	r6, sl
  2c3aa2:	464d      	mov	r5, r9
  2c3aa4:	4644      	mov	r4, r8
  2c3aa6:	b4f0      	push	{r4, r5, r6, r7}
  2c3aa8:	4c2e      	ldr	r4, [pc, #184]	(2c3b64 <_ZN9Explosion13loadExplosionEi+0xc8>)
  2c3aaa:	4a2f      	ldr	r2, [pc, #188]	(2c3b68 <_ZN9Explosion13loadExplosionEi+0xcc>)
  2c3aac:	b095      	sub	sp, #84
  2c3aae:	447c      	add	r4, pc
  2c3ab0:	58a3      	ldr	r3, [r4, r2]
  2c3ab2:	0086      	lsls	r6, r0, #2
  2c3ab4:	1c07      	adds	r7, r0, #0
  2c3ab6:	681b      	ldr	r3, [r3, #0]
  2c3ab8:	2103      	movs	r1, #3
  2c3aba:	4690      	mov	r8, r2
  2c3abc:	9313      	str	r3, [sp, #76]
  2c3abe:	4b2b      	ldr	r3, [pc, #172]	(2c3b6c <_ZN9Explosion13loadExplosionEi+0xd0>)
  2c3ac0:	58e5      	ldr	r5, [r4, r3]
  2c3ac2:	5970      	ldr	r0, [r6, r5]
  2c3ac4:	3001      	adds	r0, #1
  2c3ac6:	f7bb e934 	blx	27ed30 <_stack+0x1fed30>
  2c3aca:	4b29      	ldr	r3, [pc, #164]	(2c3b70 <_ZN9Explosion13loadExplosionEi+0xd4>)
  2c3acc:	5171      	str	r1, [r6, r5]
  2c3ace:	58e3      	ldr	r3, [r4, r3]
  2c3ad0:	4699      	mov	r9, r3
  2c3ad2:	007b      	lsls	r3, r7, #1
  2c3ad4:	19db      	adds	r3, r3, r7
  2c3ad6:	469a      	mov	sl, r3
  2c3ad8:	4451      	add	r1, sl
  2c3ada:	0089      	lsls	r1, r1, #2
  2c3adc:	464a      	mov	r2, r9
  2c3ade:	588b      	ldr	r3, [r1, r2]
  2c3ae0:	2b00      	cmp	r3, #0
  2c3ae2:	d00c      	beq.n	2c3afe <_ZN9Explosion13loadExplosionEi+0x62>
  2c3ae4:	4642      	mov	r2, r8
  2c3ae6:	58a3      	ldr	r3, [r4, r2]
  2c3ae8:	9a13      	ldr	r2, [sp, #76]
  2c3aea:	681b      	ldr	r3, [r3, #0]
  2c3aec:	429a      	cmp	r2, r3
  2c3aee:	d137      	bne.n	2c3b60 <_ZN9Explosion13loadExplosionEi+0xc4>
  2c3af0:	b015      	add	sp, #84
  2c3af2:	bc3c      	pop	{r2, r3, r4, r5}
  2c3af4:	4690      	mov	r8, r2
  2c3af6:	4699      	mov	r9, r3
  2c3af8:	46a2      	mov	sl, r4
  2c3afa:	46ab      	mov	fp, r5
  2c3afc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c3afe:	491d      	ldr	r1, [pc, #116]	(2c3b74 <_ZN9Explosion13loadExplosionEi+0xd8>)
  2c3b00:	ab03      	add	r3, sp, #12
  2c3b02:	1c18      	adds	r0, r3, #0
  2c3b04:	1861      	adds	r1, r4, r1
  2c3b06:	1c3a      	adds	r2, r7, #0
  2c3b08:	469b      	mov	fp, r3
  2c3b0a:	f7bb e9ea 	blx	27eee0 <_stack+0x1feee0>
  2c3b0e:	5972      	ldr	r2, [r6, r5]
  2c3b10:	4f19      	ldr	r7, [pc, #100]	(2c3b78 <_ZN9Explosion13loadExplosionEi+0xdc>)
  2c3b12:	9201      	str	r2, [sp, #4]
  2c3b14:	f7be fc78 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c3b18:	59c3      	ldr	r3, [r0, r7]
  2c3b1a:	4659      	mov	r1, fp
  2c3b1c:	2201      	movs	r2, #1
  2c3b1e:	6918      	ldr	r0, [r3, #16]
  2c3b20:	4b16      	ldr	r3, [pc, #88]	(2c3b7c <_ZN9Explosion13loadExplosionEi+0xe0>)
  2c3b22:	58e3      	ldr	r3, [r4, r3]
  2c3b24:	f1b1 ff92 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  2c3b28:	9a01      	ldr	r2, [sp, #4]
  2c3b2a:	2100      	movs	r1, #0
  2c3b2c:	1c13      	adds	r3, r2, #0
  2c3b2e:	4453      	add	r3, sl
  2c3b30:	464a      	mov	r2, r9
  2c3b32:	009b      	lsls	r3, r3, #2
  2c3b34:	5098      	str	r0, [r3, r2]
  2c3b36:	5973      	ldr	r3, [r6, r5]
  2c3b38:	4453      	add	r3, sl
  2c3b3a:	009b      	lsls	r3, r3, #2
  2c3b3c:	5898      	ldr	r0, [r3, r2]
  2c3b3e:	6803      	ldr	r3, [r0, #0]
  2c3b40:	6c9b      	ldr	r3, [r3, #72]
  2c3b42:	4798      	blx	r3
  2c3b44:	f7be fc60 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c3b48:	59c3      	ldr	r3, [r0, r7]
  2c3b4a:	5972      	ldr	r2, [r6, r5]
  2c3b4c:	464d      	mov	r5, r9
  2c3b4e:	69db      	ldr	r3, [r3, #28]
  2c3b50:	4452      	add	r2, sl
  2c3b52:	0092      	lsls	r2, r2, #2
  2c3b54:	6858      	ldr	r0, [r3, #4]
  2c3b56:	5951      	ldr	r1, [r2, r5]
  2c3b58:	6803      	ldr	r3, [r0, #0]
  2c3b5a:	6ddb      	ldr	r3, [r3, #92]
  2c3b5c:	4798      	blx	r3
  2c3b5e:	e7c1      	b.n	2c3ae4 <_ZN9Explosion13loadExplosionEi+0x48>
  2c3b60:	f7ba ee76 	blx	27e850 <_stack+0x1fe850>
  2c3b64:	003b00d6 	.word	0x003b00d6
  2c3b68:	00002ec8 	.word	0x00002ec8
  2c3b6c:	00000f18 	.word	0x00000f18
  2c3b70:	00001578 	.word	0x00001578
  2c3b74:	fff467ec 	.word	0xfff467ec
  2c3b78:	000179bc 	.word	0x000179bc
  2c3b7c:	00003310 	.word	0x00003310
