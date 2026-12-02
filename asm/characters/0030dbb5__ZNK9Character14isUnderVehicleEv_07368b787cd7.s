/* _ZNK9Character14isUnderVehicleEv
 * Character::isUnderVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46465
 * Address: 0x0030dbb5  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46465
 * Status: analysis listing
 */

0030dbb4 <_ZNK9Character14isUnderVehicleEv>:
  30dbb4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30dbb6:	465f      	mov	r7, fp
  30dbb8:	4656      	mov	r6, sl
  30dbba:	464d      	mov	r5, r9
  30dbbc:	4644      	mov	r4, r8
  30dbbe:	b4f0      	push	{r4, r5, r6, r7}
  30dbc0:	23ac      	movs	r3, #172
  30dbc2:	00db      	lsls	r3, r3, #3
  30dbc4:	58c3      	ldr	r3, [r0, r3]
  30dbc6:	b097      	sub	sp, #92
  30dbc8:	1c06      	adds	r6, r0, #0
  30dbca:	2b00      	cmp	r3, #0
  30dbcc:	d100      	bne.n	30dbd0 <_ZNK9Character14isUnderVehicleEv+0x1c>
  30dbce:	e0be      	b.n	30dd4e <_ZNK9Character14isUnderVehicleEv+0x19a>
  30dbd0:	ad07      	add	r5, sp, #28
  30dbd2:	1c2b      	adds	r3, r5, #0
  30dbd4:	af13      	add	r7, sp, #76
  30dbd6:	2400      	movs	r4, #0
  30dbd8:	601c      	str	r4, [r3, #0]
  30dbda:	605c      	str	r4, [r3, #4]
  30dbdc:	609c      	str	r4, [r3, #8]
  30dbde:	330c      	adds	r3, #12
  30dbe0:	429f      	cmp	r7, r3
  30dbe2:	d1f9      	bne.n	30dbd8 <_ZNK9Character14isUnderVehicleEv+0x24>
  30dbe4:	23ac      	movs	r3, #172
  30dbe6:	00db      	lsls	r3, r3, #3
  30dbe8:	4a5d      	ldr	r2, [pc, #372]	(30dd60 <_ZNK9Character14isUnderVehicleEv+0x1ac>)
  30dbea:	58f0      	ldr	r0, [r6, r3]
  30dbec:	1c29      	adds	r1, r5, #0
  30dbee:	f03a f999 	bl	347f24 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>
  30dbf2:	6833      	ldr	r3, [r6, #0]
  30dbf4:	1c38      	adds	r0, r7, #0
  30dbf6:	1c31      	adds	r1, r6, #0
  30dbf8:	6ddb      	ldr	r3, [r3, #92]
  30dbfa:	4798      	blx	r3
  30dbfc:	9b13      	ldr	r3, [sp, #76]
  30dbfe:	687f      	ldr	r7, [r7, #4]
  30dc00:	686e      	ldr	r6, [r5, #4]
  30dc02:	469b      	mov	fp, r3
  30dc04:	9b07      	ldr	r3, [sp, #28]
  30dc06:	46ba      	mov	sl, r7
  30dc08:	68ef      	ldr	r7, [r5, #12]
  30dc0a:	4699      	mov	r9, r3
  30dc0c:	692b      	ldr	r3, [r5, #16]
  30dc0e:	1c31      	adds	r1, r6, #0
  30dc10:	4650      	mov	r0, sl
  30dc12:	4698      	mov	r8, r3
  30dc14:	69ab      	ldr	r3, [r5, #24]
  30dc16:	9302      	str	r3, [sp, #8]
  30dc18:	69eb      	ldr	r3, [r5, #28]
  30dc1a:	9303      	str	r3, [sp, #12]
  30dc1c:	6a6b      	ldr	r3, [r5, #36]
  30dc1e:	9304      	str	r3, [sp, #16]
  30dc20:	6aad      	ldr	r5, [r5, #40]
  30dc22:	9505      	str	r5, [sp, #20]
  30dc24:	f770 ee3e 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc28:	4649      	mov	r1, r9
  30dc2a:	1c05      	adds	r5, r0, #0
  30dc2c:	1c38      	adds	r0, r7, #0
  30dc2e:	f770 ee3a 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc32:	1c01      	adds	r1, r0, #0
  30dc34:	1c28      	adds	r0, r5, #0
  30dc36:	f771 eaaa 	blx	27f18c <_stack+0x1ff18c>
  30dc3a:	4649      	mov	r1, r9
  30dc3c:	9001      	str	r0, [sp, #4]
  30dc3e:	4658      	mov	r0, fp
  30dc40:	f770 ee30 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc44:	1c31      	adds	r1, r6, #0
  30dc46:	1c05      	adds	r5, r0, #0
  30dc48:	4640      	mov	r0, r8
  30dc4a:	f770 ee2c 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc4e:	1c01      	adds	r1, r0, #0
  30dc50:	1c28      	adds	r0, r5, #0
  30dc52:	f771 ea9c 	blx	27f18c <_stack+0x1ff18c>
  30dc56:	1c01      	adds	r1, r0, #0
  30dc58:	9801      	ldr	r0, [sp, #4]
  30dc5a:	f770 ee24 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc5e:	1c21      	adds	r1, r4, #0
  30dc60:	f770 efbe 	blx	27ebe0 <_stack+0x1febe0>
  30dc64:	2800      	cmp	r0, #0
  30dc66:	d172      	bne.n	30dd4e <_ZNK9Character14isUnderVehicleEv+0x19a>
  30dc68:	4641      	mov	r1, r8
  30dc6a:	4650      	mov	r0, sl
  30dc6c:	f770 ee1a 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc70:	1c39      	adds	r1, r7, #0
  30dc72:	1c05      	adds	r5, r0, #0
  30dc74:	9802      	ldr	r0, [sp, #8]
  30dc76:	f770 ee16 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc7a:	1c01      	adds	r1, r0, #0
  30dc7c:	1c28      	adds	r0, r5, #0
  30dc7e:	f771 ea86 	blx	27f18c <_stack+0x1ff18c>
  30dc82:	1c39      	adds	r1, r7, #0
  30dc84:	9001      	str	r0, [sp, #4]
  30dc86:	4658      	mov	r0, fp
  30dc88:	f770 ee0c 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc8c:	4641      	mov	r1, r8
  30dc8e:	1c05      	adds	r5, r0, #0
  30dc90:	9803      	ldr	r0, [sp, #12]
  30dc92:	f770 ee08 	blx	27e8a4 <_stack+0x1fe8a4>
  30dc96:	1c01      	adds	r1, r0, #0
  30dc98:	1c28      	adds	r0, r5, #0
  30dc9a:	f771 ea78 	blx	27f18c <_stack+0x1ff18c>
  30dc9e:	1c01      	adds	r1, r0, #0
  30dca0:	9801      	ldr	r0, [sp, #4]
  30dca2:	f770 ee00 	blx	27e8a4 <_stack+0x1fe8a4>
  30dca6:	1c21      	adds	r1, r4, #0
  30dca8:	f770 ef9a 	blx	27ebe0 <_stack+0x1febe0>
  30dcac:	2800      	cmp	r0, #0
  30dcae:	d14e      	bne.n	30dd4e <_ZNK9Character14isUnderVehicleEv+0x19a>
  30dcb0:	9903      	ldr	r1, [sp, #12]
  30dcb2:	4650      	mov	r0, sl
  30dcb4:	f770 edf6 	blx	27e8a4 <_stack+0x1fe8a4>
  30dcb8:	9902      	ldr	r1, [sp, #8]
  30dcba:	1c05      	adds	r5, r0, #0
  30dcbc:	9804      	ldr	r0, [sp, #16]
  30dcbe:	f770 edf2 	blx	27e8a4 <_stack+0x1fe8a4>
  30dcc2:	1c01      	adds	r1, r0, #0
  30dcc4:	1c28      	adds	r0, r5, #0
  30dcc6:	f771 ea62 	blx	27f18c <_stack+0x1ff18c>
  30dcca:	9902      	ldr	r1, [sp, #8]
  30dccc:	1c07      	adds	r7, r0, #0
  30dcce:	4658      	mov	r0, fp
  30dcd0:	f770 ede8 	blx	27e8a4 <_stack+0x1fe8a4>
  30dcd4:	9903      	ldr	r1, [sp, #12]
  30dcd6:	1c05      	adds	r5, r0, #0
  30dcd8:	9805      	ldr	r0, [sp, #20]
  30dcda:	f770 ede4 	blx	27e8a4 <_stack+0x1fe8a4>
  30dcde:	1c01      	adds	r1, r0, #0
  30dce0:	1c28      	adds	r0, r5, #0
  30dce2:	f771 ea54 	blx	27f18c <_stack+0x1ff18c>
  30dce6:	1c01      	adds	r1, r0, #0
  30dce8:	1c38      	adds	r0, r7, #0
  30dcea:	f770 eddc 	blx	27e8a4 <_stack+0x1fe8a4>
  30dcee:	1c21      	adds	r1, r4, #0
  30dcf0:	f770 ef76 	blx	27ebe0 <_stack+0x1febe0>
  30dcf4:	2800      	cmp	r0, #0
  30dcf6:	d12a      	bne.n	30dd4e <_ZNK9Character14isUnderVehicleEv+0x19a>
  30dcf8:	9905      	ldr	r1, [sp, #20]
  30dcfa:	4650      	mov	r0, sl
  30dcfc:	f770 edd2 	blx	27e8a4 <_stack+0x1fe8a4>
  30dd00:	9904      	ldr	r1, [sp, #16]
  30dd02:	1c05      	adds	r5, r0, #0
  30dd04:	4648      	mov	r0, r9
  30dd06:	f770 edce 	blx	27e8a4 <_stack+0x1fe8a4>
  30dd0a:	1c01      	adds	r1, r0, #0
  30dd0c:	1c28      	adds	r0, r5, #0
  30dd0e:	f771 ea3e 	blx	27f18c <_stack+0x1ff18c>
  30dd12:	9904      	ldr	r1, [sp, #16]
  30dd14:	4680      	mov	r8, r0
  30dd16:	4658      	mov	r0, fp
  30dd18:	f770 edc4 	blx	27e8a4 <_stack+0x1fe8a4>
  30dd1c:	9905      	ldr	r1, [sp, #20]
  30dd1e:	1c05      	adds	r5, r0, #0
  30dd20:	1c30      	adds	r0, r6, #0
  30dd22:	f770 edc0 	blx	27e8a4 <_stack+0x1fe8a4>
  30dd26:	1c01      	adds	r1, r0, #0
  30dd28:	1c28      	adds	r0, r5, #0
  30dd2a:	f771 ea30 	blx	27f18c <_stack+0x1ff18c>
  30dd2e:	1c01      	adds	r1, r0, #0
  30dd30:	4640      	mov	r0, r8
  30dd32:	f770 edb8 	blx	27e8a4 <_stack+0x1fe8a4>
  30dd36:	1c21      	adds	r1, r4, #0
  30dd38:	2700      	movs	r7, #0
  30dd3a:	f770 ef52 	blx	27ebe0 <_stack+0x1febe0>
  30dd3e:	2800      	cmp	r0, #0
  30dd40:	d000      	beq.n	30dd44 <_ZNK9Character14isUnderVehicleEv+0x190>
  30dd42:	2701      	movs	r7, #1
  30dd44:	2001      	movs	r0, #1
  30dd46:	4047      	eors	r7, r0
  30dd48:	0638      	lsls	r0, r7, #24
  30dd4a:	0e00      	lsrs	r0, r0, #24
  30dd4c:	e000      	b.n	30dd50 <_ZNK9Character14isUnderVehicleEv+0x19c>
  30dd4e:	2000      	movs	r0, #0
  30dd50:	b017      	add	sp, #92
  30dd52:	bc3c      	pop	{r2, r3, r4, r5}
  30dd54:	4690      	mov	r8, r2
  30dd56:	4699      	mov	r9, r3
  30dd58:	46a2      	mov	sl, r4
  30dd5a:	46ab      	mov	fp, r5
  30dd5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30dd5e:	46c0      	nop			(mov r8, r8)
  30dd60:	42480000 	.word	0x42480000
