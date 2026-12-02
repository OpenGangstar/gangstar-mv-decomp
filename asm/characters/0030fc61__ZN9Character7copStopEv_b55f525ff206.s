/* _ZN9Character7copStopEv
 * Character::copStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46095
 * Address: 0x0030fc61  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46095
 * Status: analysis listing
 */

0030fc60 <_ZN9Character7copStopEv>:
  30fc60:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fc62:	465f      	mov	r7, fp
  30fc64:	4656      	mov	r6, sl
  30fc66:	464d      	mov	r5, r9
  30fc68:	4644      	mov	r4, r8
  30fc6a:	b4f0      	push	{r4, r5, r6, r7}
  30fc6c:	6802      	ldr	r2, [r0, #0]
  30fc6e:	2386      	movs	r3, #134
  30fc70:	005b      	lsls	r3, r3, #1
  30fc72:	b08d      	sub	sp, #52
  30fc74:	58d3      	ldr	r3, [r2, r3]
  30fc76:	1c04      	adds	r4, r0, #0
  30fc78:	4798      	blx	r3
  30fc7a:	21fe      	movs	r1, #254
  30fc7c:	0589      	lsls	r1, r1, #22
  30fc7e:	1c05      	adds	r5, r0, #0
  30fc80:	f036 f8aa 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  30fc84:	4b33      	ldr	r3, [pc, #204]	(30fd54 <_ZN9Character7copStopEv+0xf4>)
  30fc86:	af09      	add	r7, sp, #36
  30fc88:	26ab      	movs	r6, #171
  30fc8a:	58e1      	ldr	r1, [r4, r3]
  30fc8c:	1c38      	adds	r0, r7, #0
  30fc8e:	00f6      	lsls	r6, r6, #3
  30fc90:	680b      	ldr	r3, [r1, #0]
  30fc92:	6ddb      	ldr	r3, [r3, #92]
  30fc94:	4798      	blx	r3
  30fc96:	59a1      	ldr	r1, [r4, r6]
  30fc98:	ab06      	add	r3, sp, #24
  30fc9a:	4698      	mov	r8, r3
  30fc9c:	680b      	ldr	r3, [r1, #0]
  30fc9e:	4640      	mov	r0, r8
  30fca0:	6ddb      	ldr	r3, [r3, #92]
  30fca2:	4798      	blx	r3
  30fca4:	9b09      	ldr	r3, [sp, #36]
  30fca6:	1c28      	adds	r0, r5, #0
  30fca8:	4699      	mov	r9, r3
  30fcaa:	9b06      	ldr	r3, [sp, #24]
  30fcac:	469b      	mov	fp, r3
  30fcae:	687b      	ldr	r3, [r7, #4]
  30fcb0:	9300      	str	r3, [sp, #0]
  30fcb2:	4643      	mov	r3, r8
  30fcb4:	685b      	ldr	r3, [r3, #4]
  30fcb6:	9301      	str	r3, [sp, #4]
  30fcb8:	68bf      	ldr	r7, [r7, #8]
  30fcba:	682a      	ldr	r2, [r5, #0]
  30fcbc:	4643      	mov	r3, r8
  30fcbe:	46ba      	mov	sl, r7
  30fcc0:	689f      	ldr	r7, [r3, #8]
  30fcc2:	238c      	movs	r3, #140
  30fcc4:	58d3      	ldr	r3, [r2, r3]
  30fcc6:	4798      	blx	r3
  30fcc8:	2100      	movs	r1, #0
  30fcca:	f76f e880 	blx	27edcc <_stack+0x1fedcc>
  30fcce:	2800      	cmp	r0, #0
  30fcd0:	d00c      	beq.n	30fcec <_ZN9Character7copStopEv+0x8c>
  30fcd2:	4b21      	ldr	r3, [pc, #132]	(30fd58 <_ZN9Character7copStopEv+0xf8>)
  30fcd4:	2201      	movs	r2, #1
  30fcd6:	54e2      	strb	r2, [r4, r3]
  30fcd8:	2200      	movs	r2, #0
  30fcda:	3b0f      	subs	r3, #15
  30fcdc:	50e2      	str	r2, [r4, r3]
  30fcde:	b00d      	add	sp, #52
  30fce0:	bc3c      	pop	{r2, r3, r4, r5}
  30fce2:	4690      	mov	r8, r2
  30fce4:	4699      	mov	r9, r3
  30fce6:	46a2      	mov	sl, r4
  30fce8:	46ab      	mov	fp, r5
  30fcea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30fcec:	59a1      	ldr	r1, [r4, r6]
  30fcee:	ae03      	add	r6, sp, #12
  30fcf0:	1c30      	adds	r0, r6, #0
  30fcf2:	680b      	ldr	r3, [r1, #0]
  30fcf4:	6e9b      	ldr	r3, [r3, #104]
  30fcf6:	4798      	blx	r3
  30fcf8:	4659      	mov	r1, fp
  30fcfa:	4648      	mov	r0, r9
  30fcfc:	f76e edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  30fd00:	9903      	ldr	r1, [sp, #12]
  30fd02:	f76f ea44 	blx	27f18c <_stack+0x1ff18c>
  30fd06:	9901      	ldr	r1, [sp, #4]
  30fd08:	4680      	mov	r8, r0
  30fd0a:	9800      	ldr	r0, [sp, #0]
  30fd0c:	f76e edca 	blx	27e8a4 <_stack+0x1fe8a4>
  30fd10:	6871      	ldr	r1, [r6, #4]
  30fd12:	f76f ea3c 	blx	27f18c <_stack+0x1ff18c>
  30fd16:	1c01      	adds	r1, r0, #0
  30fd18:	4640      	mov	r0, r8
  30fd1a:	f76f e960 	blx	27efdc <_stack+0x1fefdc>
  30fd1e:	1c39      	adds	r1, r7, #0
  30fd20:	4680      	mov	r8, r0
  30fd22:	4650      	mov	r0, sl
  30fd24:	f76e edbe 	blx	27e8a4 <_stack+0x1fe8a4>
  30fd28:	68b1      	ldr	r1, [r6, #8]
  30fd2a:	f76f ea30 	blx	27f18c <_stack+0x1ff18c>
  30fd2e:	1c01      	adds	r1, r0, #0
  30fd30:	4640      	mov	r0, r8
  30fd32:	f76f e954 	blx	27efdc <_stack+0x1fefdc>
  30fd36:	2100      	movs	r1, #0
  30fd38:	f76f e848 	blx	27edcc <_stack+0x1fedcc>
  30fd3c:	2800      	cmp	r0, #0
  30fd3e:	d1c8      	bne.n	30fcd2 <_ZN9Character7copStopEv+0x72>
  30fd40:	682a      	ldr	r2, [r5, #0]
  30fd42:	2388      	movs	r3, #136
  30fd44:	005b      	lsls	r3, r3, #1
  30fd46:	58d3      	ldr	r3, [r2, r3]
  30fd48:	22fe      	movs	r2, #254
  30fd4a:	1c28      	adds	r0, r5, #0
  30fd4c:	2101      	movs	r1, #1
  30fd4e:	0592      	lsls	r2, r2, #22
  30fd50:	4798      	blx	r3
  30fd52:	e7c4      	b.n	30fcde <_ZN9Character7copStopEv+0x7e>
  30fd54:	0000064c 	.word	0x0000064c
  30fd58:	000004ab 	.word	0x000004ab
