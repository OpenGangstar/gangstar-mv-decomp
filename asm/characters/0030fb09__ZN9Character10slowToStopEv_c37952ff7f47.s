/* _ZN9Character10slowToStopEv
 * Character::slowToStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65777
 * Address: 0x0030fb09  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65777
 * Status: analysis listing
 */

0030fb08 <_ZN9Character10slowToStopEv>:
  30fb08:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fb0a:	4657      	mov	r7, sl
  30fb0c:	4646      	mov	r6, r8
  30fb0e:	b4c0      	push	{r6, r7}
  30fb10:	4b44      	ldr	r3, [pc, #272]	(30fc24 <_ZN9Character10slowToStopEv+0x11c>)
  30fb12:	25ab      	movs	r5, #171
  30fb14:	00ed      	lsls	r5, r5, #3
  30fb16:	58c7      	ldr	r7, [r0, r3]
  30fb18:	23a3      	movs	r3, #163
  30fb1a:	00db      	lsls	r3, r3, #3
  30fb1c:	58c3      	ldr	r3, [r0, r3]
  30fb1e:	5941      	ldr	r1, [r0, r5]
  30fb20:	b085      	sub	sp, #20
  30fb22:	4698      	mov	r8, r3
  30fb24:	4b40      	ldr	r3, [pc, #256]	(30fc28 <_ZN9Character10slowToStopEv+0x120>)
  30fb26:	ae01      	add	r6, sp, #4
  30fb28:	1c04      	adds	r4, r0, #0
  30fb2a:	58c3      	ldr	r3, [r0, r3]
  30fb2c:	1c30      	adds	r0, r6, #0
  30fb2e:	469a      	mov	sl, r3
  30fb30:	680b      	ldr	r3, [r1, #0]
  30fb32:	6ddb      	ldr	r3, [r3, #92]
  30fb34:	4798      	blx	r3
  30fb36:	9901      	ldr	r1, [sp, #4]
  30fb38:	1c38      	adds	r0, r7, #0
  30fb3a:	f76e eeb4 	blx	27e8a4 <_stack+0x1fe8a4>
  30fb3e:	6871      	ldr	r1, [r6, #4]
  30fb40:	1c07      	adds	r7, r0, #0
  30fb42:	4640      	mov	r0, r8
  30fb44:	f76e eeae 	blx	27e8a4 <_stack+0x1fe8a4>
  30fb48:	68b1      	ldr	r1, [r6, #8]
  30fb4a:	4680      	mov	r8, r0
  30fb4c:	4650      	mov	r0, sl
  30fb4e:	f76e eeaa 	blx	27e8a4 <_stack+0x1fe8a4>
  30fb52:	1c39      	adds	r1, r7, #0
  30fb54:	1c06      	adds	r6, r0, #0
  30fb56:	1c38      	adds	r0, r7, #0
  30fb58:	f76f eb18 	blx	27f18c <_stack+0x1ff18c>
  30fb5c:	4641      	mov	r1, r8
  30fb5e:	1c07      	adds	r7, r0, #0
  30fb60:	4640      	mov	r0, r8
  30fb62:	f76f eb14 	blx	27f18c <_stack+0x1ff18c>
  30fb66:	1c01      	adds	r1, r0, #0
  30fb68:	1c38      	adds	r0, r7, #0
  30fb6a:	f76f ea38 	blx	27efdc <_stack+0x1fefdc>
  30fb6e:	1c31      	adds	r1, r6, #0
  30fb70:	1c07      	adds	r7, r0, #0
  30fb72:	1c30      	adds	r0, r6, #0
  30fb74:	f76f eb0a 	blx	27f18c <_stack+0x1ff18c>
  30fb78:	1c01      	adds	r1, r0, #0
  30fb7a:	1c38      	adds	r0, r7, #0
  30fb7c:	f76f ea2e 	blx	27efdc <_stack+0x1fefdc>
  30fb80:	1c06      	adds	r6, r0, #0
  30fb82:	5960      	ldr	r0, [r4, r5]
  30fb84:	238c      	movs	r3, #140
  30fb86:	6802      	ldr	r2, [r0, #0]
  30fb88:	58d3      	ldr	r3, [r2, r3]
  30fb8a:	4798      	blx	r3
  30fb8c:	4927      	ldr	r1, [pc, #156]	(30fc2c <_ZN9Character10slowToStopEv+0x124>)
  30fb8e:	1c07      	adds	r7, r0, #0
  30fb90:	1c30      	adds	r0, r6, #0
  30fb92:	f76f e826 	blx	27ebe0 <_stack+0x1febe0>
  30fb96:	2800      	cmp	r0, #0
  30fb98:	d005      	beq.n	30fba6 <_ZN9Character10slowToStopEv+0x9e>
  30fb9a:	1c38      	adds	r0, r7, #0
  30fb9c:	4924      	ldr	r1, [pc, #144]	(30fc30 <_ZN9Character10slowToStopEv+0x128>)
  30fb9e:	f76e ee4c 	blx	27e838 <_stack+0x1fe838>
  30fba2:	2800      	cmp	r0, #0
  30fba4:	d12a      	bne.n	30fbfc <_ZN9Character10slowToStopEv+0xf4>
  30fba6:	1c30      	adds	r0, r6, #0
  30fba8:	4922      	ldr	r1, [pc, #136]	(30fc34 <_ZN9Character10slowToStopEv+0x12c>)
  30fbaa:	f76f e81a 	blx	27ebe0 <_stack+0x1febe0>
  30fbae:	2800      	cmp	r0, #0
  30fbb0:	d12f      	bne.n	30fc12 <_ZN9Character10slowToStopEv+0x10a>
  30fbb2:	1c30      	adds	r0, r6, #0
  30fbb4:	4920      	ldr	r1, [pc, #128]	(30fc38 <_ZN9Character10slowToStopEv+0x130>)
  30fbb6:	f76f e814 	blx	27ebe0 <_stack+0x1febe0>
  30fbba:	2800      	cmp	r0, #0
  30fbbc:	d10b      	bne.n	30fbd6 <_ZN9Character10slowToStopEv+0xce>
  30fbbe:	23ab      	movs	r3, #171
  30fbc0:	00db      	lsls	r3, r3, #3
  30fbc2:	21fc      	movs	r1, #252
  30fbc4:	58e0      	ldr	r0, [r4, r3]
  30fbc6:	0589      	lsls	r1, r1, #22
  30fbc8:	f036 f8fa 	bl	345dc0 <_ZN7Vehicle10accelerateEf>
  30fbcc:	b005      	add	sp, #20
  30fbce:	bc0c      	pop	{r2, r3}
  30fbd0:	4690      	mov	r8, r2
  30fbd2:	469a      	mov	sl, r3
  30fbd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30fbd6:	23ab      	movs	r3, #171
  30fbd8:	00db      	lsls	r3, r3, #3
  30fbda:	1c30      	adds	r0, r6, #0
  30fbdc:	4917      	ldr	r1, [pc, #92]	(30fc3c <_ZN9Character10slowToStopEv+0x134>)
  30fbde:	58e4      	ldr	r4, [r4, r3]
  30fbe0:	f76e ee60 	blx	27e8a4 <_stack+0x1fe8a4>
  30fbe4:	4916      	ldr	r1, [pc, #88]	(30fc40 <_ZN9Character10slowToStopEv+0x138>)
  30fbe6:	f76f ea66 	blx	27f0b4 <_stack+0x1ff0b4>
  30fbea:	21fe      	movs	r1, #254
  30fbec:	0589      	lsls	r1, r1, #22
  30fbee:	f76f e9f6 	blx	27efdc <_stack+0x1fefdc>
  30fbf2:	1c01      	adds	r1, r0, #0
  30fbf4:	1c20      	adds	r0, r4, #0
  30fbf6:	f036 f8ef 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  30fbfa:	e7e7      	b.n	30fbcc <_ZN9Character10slowToStopEv+0xc4>
  30fbfc:	21fe      	movs	r1, #254
  30fbfe:	5960      	ldr	r0, [r4, r5]
  30fc00:	0589      	lsls	r1, r1, #22
  30fc02:	f036 f8e9 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  30fc06:	6822      	ldr	r2, [r4, #0]
  30fc08:	23a4      	movs	r3, #164
  30fc0a:	1c20      	adds	r0, r4, #0
  30fc0c:	58d3      	ldr	r3, [r2, r3]
  30fc0e:	4798      	blx	r3
  30fc10:	e7dc      	b.n	30fbcc <_ZN9Character10slowToStopEv+0xc4>
  30fc12:	23ab      	movs	r3, #171
  30fc14:	00db      	lsls	r3, r3, #3
  30fc16:	21fe      	movs	r1, #254
  30fc18:	58e0      	ldr	r0, [r4, r3]
  30fc1a:	0589      	lsls	r1, r1, #22
  30fc1c:	f036 f8dc 	bl	345dd8 <_ZN7Vehicle5brakeEf>
  30fc20:	e7d4      	b.n	30fbcc <_ZN9Character10slowToStopEv+0xc4>
  30fc22:	46c0      	nop			(mov r8, r8)
  30fc24:	00000514 	.word	0x00000514
  30fc28:	0000051c 	.word	0x0000051c
  30fc2c:	48927c00 	.word	0x48927c00
  30fc30:	40a00000 	.word	0x40a00000
  30fc34:	48742400 	.word	0x48742400
  30fc38:	49f42400 	.word	0x49f42400
  30fc3c:	48afc800 	.word	0x48afc800
  30fc40:	c81c4000 	.word	0xc81c4000
