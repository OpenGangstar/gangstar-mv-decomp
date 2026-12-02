/* _ZN9SpawnZone8PostLoadEv
 * SpawnZone::PostLoad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64577
 * Address: 0x0032ed19  Size: 0x2c8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64577
 * Status: analysis listing
 */

0032ed18 <_ZN9SpawnZone8PostLoadEv>:
  32ed18:	b5f0      	push	{r4, r5, r6, r7, lr}
  32ed1a:	465f      	mov	r7, fp
  32ed1c:	4656      	mov	r6, sl
  32ed1e:	464d      	mov	r5, r9
  32ed20:	4644      	mov	r4, r8
  32ed22:	b4f0      	push	{r4, r5, r6, r7}
  32ed24:	49ab      	ldr	r1, [pc, #684]	(32efd4 <_ZN9SpawnZone8PostLoadEv+0x2bc>)
  32ed26:	1c04      	adds	r4, r0, #0
  32ed28:	6a80      	ldr	r0, [r0, #40]
  32ed2a:	468a      	mov	sl, r1
  32ed2c:	44fa      	add	sl, pc
  32ed2e:	b099      	sub	sp, #100
  32ed30:	2806      	cmp	r0, #6
  32ed32:	d100      	bne.n	32ed36 <_ZN9SpawnZone8PostLoadEv+0x1e>
  32ed34:	e0ae      	b.n	32ee94 <_ZN9SpawnZone8PostLoadEv+0x17c>
  32ed36:	2811      	cmp	r0, #17
  32ed38:	d100      	bne.n	32ed3c <_ZN9SpawnZone8PostLoadEv+0x24>
  32ed3a:	e0ab      	b.n	32ee94 <_ZN9SpawnZone8PostLoadEv+0x17c>
  32ed3c:	2805      	cmp	r0, #5
  32ed3e:	d100      	bne.n	32ed42 <_ZN9SpawnZone8PostLoadEv+0x2a>
  32ed40:	e0a8      	b.n	32ee94 <_ZN9SpawnZone8PostLoadEv+0x17c>
  32ed42:	2810      	cmp	r0, #16
  32ed44:	d042      	beq.n	32edcc <_ZN9SpawnZone8PostLoadEv+0xb4>
  32ed46:	1c21      	adds	r1, r4, #0
  32ed48:	1c22      	adds	r2, r4, #0
  32ed4a:	3130      	adds	r1, #48
  32ed4c:	3270      	adds	r2, #112
  32ed4e:	f781 f8e3 	bl	2aff18 <_ZN16PhysicAttributes18FillPointsFromZoneEiRKN6glitch4core8aabbox3dIfEERSt6vectorI14SpawnPointInfo13GameAllocatorIS7_EE>
  32ed52:	217c      	movs	r1, #124
  32ed54:	1909      	adds	r1, r1, r4
  32ed56:	6f23      	ldr	r3, [r4, #112]
  32ed58:	4689      	mov	r9, r1
  32ed5a:	6f61      	ldr	r1, [r4, #116]
  32ed5c:	4a9e      	ldr	r2, [pc, #632]	(32efd8 <_ZN9SpawnZone8PostLoadEv+0x2c0>)
  32ed5e:	4648      	mov	r0, r9
  32ed60:	1ac9      	subs	r1, r1, r3
  32ed62:	1089      	asrs	r1, r1, #2
  32ed64:	4692      	mov	sl, r2
  32ed66:	1c0b      	adds	r3, r1, #0
  32ed68:	4651      	mov	r1, sl
  32ed6a:	4359      	muls	r1, r3
  32ed6c:	f7fe f828 	bl	32cdc0 <_ZNSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE7reserveEj>
  32ed70:	6f23      	ldr	r3, [r4, #112]
  32ed72:	6f62      	ldr	r2, [r4, #116]
  32ed74:	1ad2      	subs	r2, r2, r3
  32ed76:	1092      	asrs	r2, r2, #2
  32ed78:	1c16      	adds	r6, r2, #0
  32ed7a:	4652      	mov	r2, sl
  32ed7c:	4372      	muls	r2, r6
  32ed7e:	2a00      	cmp	r2, #0
  32ed80:	d01d      	beq.n	32edbe <_ZN9SpawnZone8PostLoadEv+0xa6>
  32ed82:	2084      	movs	r0, #132
  32ed84:	a917      	add	r1, sp, #92
  32ed86:	2500      	movs	r5, #0
  32ed88:	2700      	movs	r7, #0
  32ed8a:	2680      	movs	r6, #128
  32ed8c:	4680      	mov	r8, r0
  32ed8e:	468b      	mov	fp, r1
  32ed90:	195b      	adds	r3, r3, r5
  32ed92:	9317      	str	r3, [sp, #92]
  32ed94:	4640      	mov	r0, r8
  32ed96:	59a1      	ldr	r1, [r4, r6]
  32ed98:	5822      	ldr	r2, [r4, r0]
  32ed9a:	4291      	cmp	r1, r2
  32ed9c:	d100      	bne.n	32eda0 <_ZN9SpawnZone8PostLoadEv+0x88>
  32ed9e:	e074      	b.n	32ee8a <_ZN9SpawnZone8PostLoadEv+0x172>
  32eda0:	600b      	str	r3, [r1, #0]
  32eda2:	59a3      	ldr	r3, [r4, r6]
  32eda4:	3304      	adds	r3, #4
  32eda6:	51a3      	str	r3, [r4, r6]
  32eda8:	6f23      	ldr	r3, [r4, #112]
  32edaa:	6f62      	ldr	r2, [r4, #116]
  32edac:	3701      	adds	r7, #1
  32edae:	352c      	adds	r5, #44
  32edb0:	1ad2      	subs	r2, r2, r3
  32edb2:	1092      	asrs	r2, r2, #2
  32edb4:	1c11      	adds	r1, r2, #0
  32edb6:	4652      	mov	r2, sl
  32edb8:	434a      	muls	r2, r1
  32edba:	4297      	cmp	r7, r2
  32edbc:	d3e8      	bcc.n	32ed90 <_ZN9SpawnZone8PostLoadEv+0x78>
  32edbe:	b019      	add	sp, #100
  32edc0:	bc3c      	pop	{r2, r3, r4, r5}
  32edc2:	4690      	mov	r8, r2
  32edc4:	4699      	mov	r9, r3
  32edc6:	46a2      	mov	sl, r4
  32edc8:	46ab      	mov	fp, r5
  32edca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32edcc:	4b83      	ldr	r3, [pc, #524]	(32efdc <_ZN9SpawnZone8PostLoadEv+0x2c4>)
  32edce:	4656      	mov	r6, sl
  32edd0:	4699      	mov	r9, r3
  32edd2:	444e      	add	r6, r9
  32edd4:	6833      	ldr	r3, [r6, #0]
  32edd6:	681d      	ldr	r5, [r3, #0]
  32edd8:	685b      	ldr	r3, [r3, #4]
  32edda:	429d      	cmp	r5, r3
  32eddc:	d0b9      	beq.n	32ed52 <_ZN9SpawnZone8PostLoadEv+0x3a>
  32edde:	1c27      	adds	r7, r4, #0
  32ede0:	466b      	mov	r3, sp
  32ede2:	3770      	adds	r7, #112
  32ede4:	a80d      	add	r0, sp, #52
  32ede6:	3340      	adds	r3, #64
  32ede8:	4669      	mov	r1, sp
  32edea:	466a      	mov	r2, sp
  32edec:	9703      	str	r7, [sp, #12]
  32edee:	4683      	mov	fp, r0
  32edf0:	3138      	adds	r1, #56
  32edf2:	323c      	adds	r2, #60
  32edf4:	9306      	str	r3, [sp, #24]
  32edf6:	af11      	add	r7, sp, #68
  32edf8:	464b      	mov	r3, r9
  32edfa:	3014      	adds	r0, #20
  32edfc:	ae0c      	add	r6, sp, #48
  32edfe:	9104      	str	r1, [sp, #16]
  32ee00:	9205      	str	r2, [sp, #20]
  32ee02:	46b8      	mov	r8, r7
  32ee04:	9007      	str	r0, [sp, #28]
  32ee06:	46a1      	mov	r9, r4
  32ee08:	9308      	str	r3, [sp, #32]
  32ee0a:	e006      	b.n	32ee1a <_ZN9SpawnZone8PostLoadEv+0x102>
  32ee0c:	9808      	ldr	r0, [sp, #32]
  32ee0e:	4657      	mov	r7, sl
  32ee10:	3504      	adds	r5, #4
  32ee12:	583b      	ldr	r3, [r7, r0]
  32ee14:	685b      	ldr	r3, [r3, #4]
  32ee16:	429d      	cmp	r5, r3
  32ee18:	d035      	beq.n	32ee86 <_ZN9SpawnZone8PostLoadEv+0x16e>
  32ee1a:	682b      	ldr	r3, [r5, #0]
  32ee1c:	6a9a      	ldr	r2, [r3, #40]
  32ee1e:	2a10      	cmp	r2, #16
  32ee20:	d1f4      	bne.n	32ee0c <_ZN9SpawnZone8PostLoadEv+0xf4>
  32ee22:	9c04      	ldr	r4, [sp, #16]
  32ee24:	2100      	movs	r1, #0
  32ee26:	9f05      	ldr	r7, [sp, #20]
  32ee28:	6021      	str	r1, [r4, #0]
  32ee2a:	9806      	ldr	r0, [sp, #24]
  32ee2c:	9c07      	ldr	r4, [sp, #28]
  32ee2e:	465a      	mov	r2, fp
  32ee30:	6011      	str	r1, [r2, #0]
  32ee32:	4642      	mov	r2, r8
  32ee34:	6031      	str	r1, [r6, #0]
  32ee36:	6039      	str	r1, [r7, #0]
  32ee38:	6001      	str	r1, [r0, #0]
  32ee3a:	6011      	str	r1, [r2, #0]
  32ee3c:	6021      	str	r1, [r4, #0]
  32ee3e:	9113      	str	r1, [sp, #76]
  32ee40:	9114      	str	r1, [sp, #80]
  32ee42:	9115      	str	r1, [sp, #84]
  32ee44:	9116      	str	r1, [sp, #88]
  32ee46:	8c1a      	ldrh	r2, [r3, #32]
  32ee48:	2710      	movs	r7, #16
  32ee4a:	18ff      	adds	r7, r7, r3
  32ee4c:	7032      	strb	r2, [r6, #0]
  32ee4e:	8c5a      	ldrh	r2, [r3, #34]
  32ee50:	4641      	mov	r1, r8
  32ee52:	3504      	adds	r5, #4
  32ee54:	8072      	strh	r2, [r6, #2]
  32ee56:	2201      	movs	r2, #1
  32ee58:	4252      	negs	r2, r2
  32ee5a:	80b2      	strh	r2, [r6, #4]
  32ee5c:	685a      	ldr	r2, [r3, #4]
  32ee5e:	60b2      	str	r2, [r6, #8]
  32ee60:	689a      	ldr	r2, [r3, #8]
  32ee62:	60f2      	str	r2, [r6, #12]
  32ee64:	68da      	ldr	r2, [r3, #12]
  32ee66:	6132      	str	r2, [r6, #16]
  32ee68:	cf15      	ldmia	r7!, {r0, r2, r4}
  32ee6a:	c115      	stmia	r1!, {r0, r2, r4}
  32ee6c:	683a      	ldr	r2, [r7, #0]
  32ee6e:	4657      	mov	r7, sl
  32ee70:	600a      	str	r2, [r1, #0]
  32ee72:	6273      	str	r3, [r6, #36]
  32ee74:	9803      	ldr	r0, [sp, #12]
  32ee76:	1c31      	adds	r1, r6, #0
  32ee78:	f777 f82a 	bl	2a5ed0 <_ZNSt6vectorI14SpawnPointInfo13GameAllocatorIS0_EE9push_backERKS0_>
  32ee7c:	9808      	ldr	r0, [sp, #32]
  32ee7e:	583b      	ldr	r3, [r7, r0]
  32ee80:	685b      	ldr	r3, [r3, #4]
  32ee82:	429d      	cmp	r5, r3
  32ee84:	d1c9      	bne.n	32ee1a <_ZN9SpawnZone8PostLoadEv+0x102>
  32ee86:	464c      	mov	r4, r9
  32ee88:	e763      	b.n	32ed52 <_ZN9SpawnZone8PostLoadEv+0x3a>
  32ee8a:	4648      	mov	r0, r9
  32ee8c:	465a      	mov	r2, fp
  32ee8e:	f7ff ff17 	bl	32ecc0 <_ZNSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE18_M_insert_overflowEPS2_RKS2_RKSt11__true_typejb.clone.7>
  32ee92:	e789      	b.n	32eda8 <_ZN9SpawnZone8PostLoadEv+0x90>
  32ee94:	4a51      	ldr	r2, [pc, #324]	(32efdc <_ZN9SpawnZone8PostLoadEv+0x2c4>)
  32ee96:	4656      	mov	r6, sl
  32ee98:	4691      	mov	r9, r2
  32ee9a:	444e      	add	r6, r9
  32ee9c:	6833      	ldr	r3, [r6, #0]
  32ee9e:	681d      	ldr	r5, [r3, #0]
  32eea0:	685b      	ldr	r3, [r3, #4]
  32eea2:	429d      	cmp	r5, r3
  32eea4:	d100      	bne.n	32eea8 <_ZN9SpawnZone8PostLoadEv+0x190>
  32eea6:	e754      	b.n	32ed52 <_ZN9SpawnZone8PostLoadEv+0x3a>
  32eea8:	2000      	movs	r0, #0
  32eeaa:	4669      	mov	r1, sp
  32eeac:	3134      	adds	r1, #52
  32eeae:	1c27      	adds	r7, r4, #0
  32eeb0:	4680      	mov	r8, r0
  32eeb2:	466a      	mov	r2, sp
  32eeb4:	466b      	mov	r3, sp
  32eeb6:	466e      	mov	r6, sp
  32eeb8:	4668      	mov	r0, sp
  32eeba:	3770      	adds	r7, #112
  32eebc:	9108      	str	r1, [sp, #32]
  32eebe:	3238      	adds	r2, #56
  32eec0:	333c      	adds	r3, #60
  32eec2:	3640      	adds	r6, #64
  32eec4:	3044      	adds	r0, #68
  32eec6:	4651      	mov	r1, sl
  32eec8:	9707      	str	r7, [sp, #28]
  32eeca:	9209      	str	r2, [sp, #36]
  32eecc:	af0c      	add	r7, sp, #48
  32eece:	930a      	str	r3, [sp, #40]
  32eed0:	960b      	str	r6, [sp, #44]
  32eed2:	9004      	str	r0, [sp, #16]
  32eed4:	9401      	str	r4, [sp, #4]
  32eed6:	9105      	str	r1, [sp, #20]
  32eed8:	46cb      	mov	fp, r9
  32eeda:	e00a      	b.n	32eef2 <_ZN9SpawnZone8PostLoadEv+0x1da>
  32eedc:	2b11      	cmp	r3, #17
  32eede:	d00c      	beq.n	32eefa <_ZN9SpawnZone8PostLoadEv+0x1e2>
  32eee0:	2b05      	cmp	r3, #5
  32eee2:	d00a      	beq.n	32eefa <_ZN9SpawnZone8PostLoadEv+0x1e2>
  32eee4:	9905      	ldr	r1, [sp, #20]
  32eee6:	465a      	mov	r2, fp
  32eee8:	3504      	adds	r5, #4
  32eeea:	588b      	ldr	r3, [r1, r2]
  32eeec:	685b      	ldr	r3, [r3, #4]
  32eeee:	429d      	cmp	r5, r3
  32eef0:	d06c      	beq.n	32efcc <_ZN9SpawnZone8PostLoadEv+0x2b4>
  32eef2:	682c      	ldr	r4, [r5, #0]
  32eef4:	6aa3      	ldr	r3, [r4, #40]
  32eef6:	2b06      	cmp	r3, #6
  32eef8:	d1f0      	bne.n	32eedc <_ZN9SpawnZone8PostLoadEv+0x1c4>
  32eefa:	6860      	ldr	r0, [r4, #4]
  32eefc:	9b01      	ldr	r3, [sp, #4]
  32eefe:	2600      	movs	r6, #0
  32ef00:	9006      	str	r0, [sp, #24]
  32ef02:	68a1      	ldr	r1, [r4, #8]
  32ef04:	68e2      	ldr	r2, [r4, #12]
  32ef06:	468a      	mov	sl, r1
  32ef08:	6b19      	ldr	r1, [r3, #48]
  32ef0a:	4691      	mov	r9, r2
  32ef0c:	f74f ed36 	blx	27e97c <_stack+0x1fe97c>
  32ef10:	9603      	str	r6, [sp, #12]
  32ef12:	2800      	cmp	r0, #0
  32ef14:	d008      	beq.n	32ef28 <_ZN9SpawnZone8PostLoadEv+0x210>
  32ef16:	9a01      	ldr	r2, [sp, #4]
  32ef18:	9806      	ldr	r0, [sp, #24]
  32ef1a:	6bd1      	ldr	r1, [r2, #60]
  32ef1c:	f74f ef56 	blx	27edcc <_stack+0x1fedcc>
  32ef20:	2800      	cmp	r0, #0
  32ef22:	d001      	beq.n	32ef28 <_ZN9SpawnZone8PostLoadEv+0x210>
  32ef24:	2301      	movs	r3, #1
  32ef26:	9303      	str	r3, [sp, #12]
  32ef28:	9e01      	ldr	r6, [sp, #4]
  32ef2a:	4650      	mov	r0, sl
  32ef2c:	6b71      	ldr	r1, [r6, #52]
  32ef2e:	f74f ed26 	blx	27e97c <_stack+0x1fe97c>
  32ef32:	2800      	cmp	r0, #0
  32ef34:	d04c      	beq.n	32efd0 <_ZN9SpawnZone8PostLoadEv+0x2b8>
  32ef36:	9a01      	ldr	r2, [sp, #4]
  32ef38:	4650      	mov	r0, sl
  32ef3a:	6c11      	ldr	r1, [r2, #64]
  32ef3c:	f74f ef46 	blx	27edcc <_stack+0x1fedcc>
  32ef40:	2800      	cmp	r0, #0
  32ef42:	d045      	beq.n	32efd0 <_ZN9SpawnZone8PostLoadEv+0x2b8>
  32ef44:	9e03      	ldr	r6, [sp, #12]
  32ef46:	2301      	movs	r3, #1
  32ef48:	401e      	ands	r6, r3
  32ef4a:	9a01      	ldr	r2, [sp, #4]
  32ef4c:	4648      	mov	r0, r9
  32ef4e:	6b91      	ldr	r1, [r2, #56]
  32ef50:	f74f ed14 	blx	27e97c <_stack+0x1fe97c>
  32ef54:	2800      	cmp	r0, #0
  32ef56:	d0c5      	beq.n	32eee4 <_ZN9SpawnZone8PostLoadEv+0x1cc>
  32ef58:	9b01      	ldr	r3, [sp, #4]
  32ef5a:	4648      	mov	r0, r9
  32ef5c:	6c59      	ldr	r1, [r3, #68]
  32ef5e:	f74f ef36 	blx	27edcc <_stack+0x1fedcc>
  32ef62:	2800      	cmp	r0, #0
  32ef64:	d0be      	beq.n	32eee4 <_ZN9SpawnZone8PostLoadEv+0x1cc>
  32ef66:	2001      	movs	r0, #1
  32ef68:	4206      	tst	r6, r0
  32ef6a:	d0bb      	beq.n	32eee4 <_ZN9SpawnZone8PostLoadEv+0x1cc>
  32ef6c:	9a08      	ldr	r2, [sp, #32]
  32ef6e:	4641      	mov	r1, r8
  32ef70:	9b09      	ldr	r3, [sp, #36]
  32ef72:	6011      	str	r1, [r2, #0]
  32ef74:	9e0a      	ldr	r6, [sp, #40]
  32ef76:	980b      	ldr	r0, [sp, #44]
  32ef78:	9a04      	ldr	r2, [sp, #16]
  32ef7a:	6039      	str	r1, [r7, #0]
  32ef7c:	6031      	str	r1, [r6, #0]
  32ef7e:	6001      	str	r1, [r0, #0]
  32ef80:	6019      	str	r1, [r3, #0]
  32ef82:	6011      	str	r1, [r2, #0]
  32ef84:	9112      	str	r1, [sp, #72]
  32ef86:	9113      	str	r1, [sp, #76]
  32ef88:	9114      	str	r1, [sp, #80]
  32ef8a:	9115      	str	r1, [sp, #84]
  32ef8c:	9116      	str	r1, [sp, #88]
  32ef8e:	8c23      	ldrh	r3, [r4, #32]
  32ef90:	4648      	mov	r0, r9
  32ef92:	4656      	mov	r6, sl
  32ef94:	703b      	strb	r3, [r7, #0]
  32ef96:	8c63      	ldrh	r3, [r4, #34]
  32ef98:	2110      	movs	r1, #16
  32ef9a:	6138      	str	r0, [r7, #16]
  32ef9c:	807b      	strh	r3, [r7, #2]
  32ef9e:	2301      	movs	r3, #1
  32efa0:	425b      	negs	r3, r3
  32efa2:	80bb      	strh	r3, [r7, #4]
  32efa4:	9b06      	ldr	r3, [sp, #24]
  32efa6:	60fe      	str	r6, [r7, #12]
  32efa8:	1909      	adds	r1, r1, r4
  32efaa:	60bb      	str	r3, [r7, #8]
  32efac:	c949      	ldmia	r1!, {r0, r3, r6}
  32efae:	c249      	stmia	r2!, {r0, r3, r6}
  32efb0:	680b      	ldr	r3, [r1, #0]
  32efb2:	1c39      	adds	r1, r7, #0
  32efb4:	3504      	adds	r5, #4
  32efb6:	6013      	str	r3, [r2, #0]
  32efb8:	627c      	str	r4, [r7, #36]
  32efba:	9807      	ldr	r0, [sp, #28]
  32efbc:	f776 ff88 	bl	2a5ed0 <_ZNSt6vectorI14SpawnPointInfo13GameAllocatorIS0_EE9push_backERKS0_>
  32efc0:	9905      	ldr	r1, [sp, #20]
  32efc2:	465a      	mov	r2, fp
  32efc4:	588b      	ldr	r3, [r1, r2]
  32efc6:	685b      	ldr	r3, [r3, #4]
  32efc8:	429d      	cmp	r5, r3
  32efca:	d192      	bne.n	32eef2 <_ZN9SpawnZone8PostLoadEv+0x1da>
  32efcc:	9c01      	ldr	r4, [sp, #4]
  32efce:	e6c0      	b.n	32ed52 <_ZN9SpawnZone8PostLoadEv+0x3a>
  32efd0:	2600      	movs	r6, #0
  32efd2:	e7ba      	b.n	32ef4a <_ZN9SpawnZone8PostLoadEv+0x232>
  32efd4:	00344e58 	.word	0x00344e58
  32efd8:	ba2e8ba3 	.word	0xba2e8ba3
  32efdc:	00001c28 	.word	0x00001c28
