/* _ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_
 * BulletTraceManager::PlayBulletTrace(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, bool, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59232
 * Address: 0x0030aca1  Size: 0x214
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59232
 * Status: analysis listing
 */

0030aca0 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_>:
  30aca0:	b5f0      	push	{r4, r5, r6, r7, lr}
  30aca2:	465f      	mov	r7, fp
  30aca4:	4656      	mov	r6, sl
  30aca6:	464d      	mov	r5, r9
  30aca8:	4644      	mov	r4, r8
  30acaa:	b4f0      	push	{r4, r5, r6, r7}
  30acac:	b089      	sub	sp, #36
  30acae:	1c06      	adds	r6, r0, #0
  30acb0:	9812      	ldr	r0, [sp, #72]
  30acb2:	4682      	mov	sl, r0
  30acb4:	20bb      	movs	r0, #187
  30acb6:	0080      	lsls	r0, r0, #2
  30acb8:	5834      	ldr	r4, [r6, r0]
  30acba:	2c07      	cmp	r4, #7
  30acbc:	dd00      	ble.n	30acc0 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x20>
  30acbe:	e0e7      	b.n	30ae90 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x1f0>
  30acc0:	00e5      	lsls	r5, r4, #3
  30acc2:	1c67      	adds	r7, r4, #1
  30acc4:	5037      	str	r7, [r6, r0]
  30acc6:	9501      	str	r5, [sp, #4]
  30acc8:	1b28      	subs	r0, r5, r4
  30acca:	680d      	ldr	r5, [r1, #0]
  30accc:	00c0      	lsls	r0, r0, #3
  30acce:	2796      	movs	r7, #150
  30acd0:	1830      	adds	r0, r6, r0
  30acd2:	007f      	lsls	r7, r7, #1
  30acd4:	503d      	str	r5, [r7, r0]
  30acd6:	684d      	ldr	r5, [r1, #4]
  30acd8:	6889      	ldr	r1, [r1, #8]
  30acda:	3704      	adds	r7, #4
  30acdc:	503d      	str	r5, [r7, r0]
  30acde:	3704      	adds	r7, #4
  30ace0:	5039      	str	r1, [r7, r0]
  30ace2:	259c      	movs	r5, #156
  30ace4:	6817      	ldr	r7, [r2, #0]
  30ace6:	006d      	lsls	r5, r5, #1
  30ace8:	1941      	adds	r1, r0, r5
  30acea:	600f      	str	r7, [r1, #0]
  30acec:	6857      	ldr	r7, [r2, #4]
  30acee:	3504      	adds	r5, #4
  30acf0:	1941      	adds	r1, r0, r5
  30acf2:	6892      	ldr	r2, [r2, #8]
  30acf4:	600f      	str	r7, [r1, #0]
  30acf6:	3504      	adds	r5, #4
  30acf8:	27a4      	movs	r7, #164
  30acfa:	1941      	adds	r1, r0, r5
  30acfc:	007f      	lsls	r7, r7, #1
  30acfe:	600a      	str	r2, [r1, #0]
  30ad00:	19c2      	adds	r2, r0, r7
  30ad02:	7213      	strb	r3, [r2, #8]
  30ad04:	2b00      	cmp	r3, #0
  30ad06:	d00b      	beq.n	30ad20 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x80>
  30ad08:	21a2      	movs	r1, #162
  30ad0a:	4655      	mov	r5, sl
  30ad0c:	0049      	lsls	r1, r1, #1
  30ad0e:	1843      	adds	r3, r0, r1
  30ad10:	6829      	ldr	r1, [r5, #0]
  30ad12:	304d      	adds	r0, #77
  30ad14:	30ff      	adds	r0, #255
  30ad16:	6019      	str	r1, [r3, #0]
  30ad18:	686b      	ldr	r3, [r5, #4]
  30ad1a:	6013      	str	r3, [r2, #0]
  30ad1c:	68ab      	ldr	r3, [r5, #8]
  30ad1e:	6003      	str	r3, [r0, #0]
  30ad20:	9f01      	ldr	r7, [sp, #4]
  30ad22:	4a5f      	ldr	r2, [pc, #380]	(30aea0 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x200>)
  30ad24:	20b0      	movs	r0, #176
  30ad26:	1b3d      	subs	r5, r7, r4
  30ad28:	00ed      	lsls	r5, r5, #3
  30ad2a:	1975      	adds	r5, r6, r5
  30ad2c:	0040      	lsls	r0, r0, #1
  30ad2e:	182b      	adds	r3, r5, r0
  30ad30:	601a      	str	r2, [r3, #0]
  30ad32:	219c      	movs	r1, #156
  30ad34:	2296      	movs	r2, #150
  30ad36:	0049      	lsls	r1, r1, #1
  30ad38:	0052      	lsls	r2, r2, #1
  30ad3a:	18aa      	adds	r2, r5, r2
  30ad3c:	1869      	adds	r1, r5, r1
  30ad3e:	9204      	str	r2, [sp, #16]
  30ad40:	9103      	str	r1, [sp, #12]
  30ad42:	6808      	ldr	r0, [r1, #0]
  30ad44:	6811      	ldr	r1, [r2, #0]
  30ad46:	f773 edae 	blx	27e8a4 <_stack+0x1fe8a4>
  30ad4a:	2798      	movs	r7, #152
  30ad4c:	239e      	movs	r3, #158
  30ad4e:	005b      	lsls	r3, r3, #1
  30ad50:	007f      	lsls	r7, r7, #1
  30ad52:	18eb      	adds	r3, r5, r3
  30ad54:	19ef      	adds	r7, r5, r7
  30ad56:	9305      	str	r3, [sp, #20]
  30ad58:	9706      	str	r7, [sp, #24]
  30ad5a:	6839      	ldr	r1, [r7, #0]
  30ad5c:	4681      	mov	r9, r0
  30ad5e:	6818      	ldr	r0, [r3, #0]
  30ad60:	f773 eda0 	blx	27e8a4 <_stack+0x1fe8a4>
  30ad64:	4682      	mov	sl, r0
  30ad66:	20a0      	movs	r0, #160
  30ad68:	0040      	lsls	r0, r0, #1
  30ad6a:	182f      	adds	r7, r5, r0
  30ad6c:	3535      	adds	r5, #53
  30ad6e:	35ff      	adds	r5, #255
  30ad70:	6829      	ldr	r1, [r5, #0]
  30ad72:	6838      	ldr	r0, [r7, #0]
  30ad74:	f773 ed96 	blx	27e8a4 <_stack+0x1fe8a4>
  30ad78:	4649      	mov	r1, r9
  30ad7a:	4680      	mov	r8, r0
  30ad7c:	4648      	mov	r0, r9
  30ad7e:	f774 ea06 	blx	27f18c <_stack+0x1ff18c>
  30ad82:	46ab      	mov	fp, r5
  30ad84:	4651      	mov	r1, sl
  30ad86:	1c05      	adds	r5, r0, #0
  30ad88:	4650      	mov	r0, sl
  30ad8a:	f774 ea00 	blx	27f18c <_stack+0x1ff18c>
  30ad8e:	1c01      	adds	r1, r0, #0
  30ad90:	1c28      	adds	r0, r5, #0
  30ad92:	f774 e924 	blx	27efdc <_stack+0x1fefdc>
  30ad96:	4641      	mov	r1, r8
  30ad98:	1c05      	adds	r5, r0, #0
  30ad9a:	4640      	mov	r0, r8
  30ad9c:	f774 e9f6 	blx	27f18c <_stack+0x1ff18c>
  30ada0:	1c01      	adds	r1, r0, #0
  30ada2:	1c28      	adds	r0, r5, #0
  30ada4:	f774 e91a 	blx	27efdc <_stack+0x1fefdc>
  30ada8:	f773 ef98 	blx	27ecdc <_stack+0x1fecdc>
  30adac:	f773 ecc0 	blx	27e730 <_stack+0x1fe730>
  30adb0:	f773 eef8 	blx	27eba4 <_stack+0x1feba4>
  30adb4:	493b      	ldr	r1, [pc, #236]	(30aea4 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x204>)
  30adb6:	1c05      	adds	r5, r0, #0
  30adb8:	f773 ef12 	blx	27ebe0 <_stack+0x1febe0>
  30adbc:	2800      	cmp	r0, #0
  30adbe:	d025      	beq.n	30ae0c <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x16c>
  30adc0:	1c29      	adds	r1, r5, #0
  30adc2:	4838      	ldr	r0, [pc, #224]	(30aea4 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x204>)
  30adc4:	f774 e976 	blx	27f0b4 <_stack+0x1ff0b4>
  30adc8:	4651      	mov	r1, sl
  30adca:	1c05      	adds	r5, r0, #0
  30adcc:	f774 e9de 	blx	27f18c <_stack+0x1ff18c>
  30add0:	9a06      	ldr	r2, [sp, #24]
  30add2:	6811      	ldr	r1, [r2, #0]
  30add4:	f774 e902 	blx	27efdc <_stack+0x1fefdc>
  30add8:	4641      	mov	r1, r8
  30adda:	4682      	mov	sl, r0
  30addc:	1c28      	adds	r0, r5, #0
  30adde:	f774 e9d6 	blx	27f18c <_stack+0x1ff18c>
  30ade2:	465b      	mov	r3, fp
  30ade4:	6819      	ldr	r1, [r3, #0]
  30ade6:	f774 e8fa 	blx	27efdc <_stack+0x1fefdc>
  30adea:	4649      	mov	r1, r9
  30adec:	4680      	mov	r8, r0
  30adee:	1c28      	adds	r0, r5, #0
  30adf0:	f774 e9cc 	blx	27f18c <_stack+0x1ff18c>
  30adf4:	9d04      	ldr	r5, [sp, #16]
  30adf6:	6829      	ldr	r1, [r5, #0]
  30adf8:	f774 e8f0 	blx	27efdc <_stack+0x1fefdc>
  30adfc:	9903      	ldr	r1, [sp, #12]
  30adfe:	4645      	mov	r5, r8
  30ae00:	4653      	mov	r3, sl
  30ae02:	6008      	str	r0, [r1, #0]
  30ae04:	9a05      	ldr	r2, [sp, #20]
  30ae06:	603d      	str	r5, [r7, #0]
  30ae08:	4d26      	ldr	r5, [pc, #152]	(30aea4 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x204>)
  30ae0a:	6013      	str	r3, [r2, #0]
  30ae0c:	9f01      	ldr	r7, [sp, #4]
  30ae0e:	20ac      	movs	r0, #172
  30ae10:	0040      	lsls	r0, r0, #1
  30ae12:	1b3c      	subs	r4, r7, r4
  30ae14:	00e4      	lsls	r4, r4, #3
  30ae16:	1936      	adds	r6, r6, r4
  30ae18:	1837      	adds	r7, r6, r0
  30ae1a:	1c29      	adds	r1, r5, #0
  30ae1c:	4822      	ldr	r0, [pc, #136]	(30aea8 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x208>)
  30ae1e:	f774 e94a 	blx	27f0b4 <_stack+0x1ff0b4>
  30ae22:	1c29      	adds	r1, r5, #0
  30ae24:	1c04      	adds	r4, r0, #0
  30ae26:	6038      	str	r0, [r7, #0]
  30ae28:	481e      	ldr	r0, [pc, #120]	(30aea4 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x204>)
  30ae2a:	f774 e944 	blx	27f0b4 <_stack+0x1ff0b4>
  30ae2e:	21ae      	movs	r1, #174
  30ae30:	0049      	lsls	r1, r1, #1
  30ae32:	1989      	adds	r1, r1, r6
  30ae34:	6008      	str	r0, [r1, #0]
  30ae36:	1c05      	adds	r5, r0, #0
  30ae38:	4688      	mov	r8, r1
  30ae3a:	1c20      	adds	r0, r4, #0
  30ae3c:	491b      	ldr	r1, [pc, #108]	(30aeac <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x20c>)
  30ae3e:	f774 e9a6 	blx	27f18c <_stack+0x1ff18c>
  30ae42:	1c04      	adds	r4, r0, #0
  30ae44:	f774 e9c0 	blx	27f1c8 <_stack+0x1ff1c8>
  30ae48:	2164      	movs	r1, #100
  30ae4a:	f773 ef72 	blx	27ed30 <_stack+0x1fed30>
  30ae4e:	1c08      	adds	r0, r1, #0
  30ae50:	f773 ef9e 	blx	27ed90 <_stack+0x1fed90>
  30ae54:	1c01      	adds	r1, r0, #0
  30ae56:	1c20      	adds	r0, r4, #0
  30ae58:	f774 e998 	blx	27f18c <_stack+0x1ff18c>
  30ae5c:	1c01      	adds	r1, r0, #0
  30ae5e:	1c28      	adds	r0, r5, #0
  30ae60:	f774 e8bc 	blx	27efdc <_stack+0x1fefdc>
  30ae64:	683c      	ldr	r4, [r7, #0]
  30ae66:	3655      	adds	r6, #85
  30ae68:	36ff      	adds	r6, #255
  30ae6a:	1c21      	adds	r1, r4, #0
  30ae6c:	6030      	str	r0, [r6, #0]
  30ae6e:	f774 e8b6 	blx	27efdc <_stack+0x1fefdc>
  30ae72:	21fe      	movs	r1, #254
  30ae74:	0589      	lsls	r1, r1, #22
  30ae76:	f773 ece0 	blx	27e838 <_stack+0x1fe838>
  30ae7a:	2800      	cmp	r0, #0
  30ae7c:	d008      	beq.n	30ae90 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x1f0>
  30ae7e:	4642      	mov	r2, r8
  30ae80:	6810      	ldr	r0, [r2, #0]
  30ae82:	1c21      	adds	r1, r4, #0
  30ae84:	f773 ed0e 	blx	27e8a4 <_stack+0x1fe8a4>
  30ae88:	4909      	ldr	r1, [pc, #36]	(30aeb0 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_+0x210>)
  30ae8a:	f773 ed0c 	blx	27e8a4 <_stack+0x1fe8a4>
  30ae8e:	6030      	str	r0, [r6, #0]
  30ae90:	b009      	add	sp, #36
  30ae92:	bc3c      	pop	{r2, r3, r4, r5}
  30ae94:	4690      	mov	r8, r2
  30ae96:	4699      	mov	r9, r3
  30ae98:	46a2      	mov	sl, r4
  30ae9a:	46ab      	mov	fp, r5
  30ae9c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30ae9e:	46c0      	nop			(mov r8, r8)
  30aea0:	40400000 	.word	0x40400000
  30aea4:	43c80000 	.word	0x43c80000
  30aea8:	437a0000 	.word	0x437a0000
  30aeac:	bc23d70a 	.word	0xbc23d70a
  30aeb0:	3a83126f 	.word	0x3a83126f
