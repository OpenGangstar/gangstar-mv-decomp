/* _ZN18BulletTraceManagerC1Ev
 * BulletTraceManager::BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66642
 * Address: 0x0030ba01  Size: 0x3e0
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66642
 * Status: analysis listing
 */

0030ba00 <_ZN18BulletTraceManagerC1Ev>:
  30ba00:	b5f0      	push	{r4, r5, r6, r7, lr}
  30ba02:	465f      	mov	r7, fp
  30ba04:	4656      	mov	r6, sl
  30ba06:	464d      	mov	r5, r9
  30ba08:	4644      	mov	r4, r8
  30ba0a:	b4f0      	push	{r4, r5, r6, r7}
  30ba0c:	49ae      	ldr	r1, [pc, #696]	(30bcc8 <_ZN18BulletTraceManagerC1Ev+0x2c8>)
  30ba0e:	23c1      	movs	r3, #193
  30ba10:	009b      	lsls	r3, r3, #2
  30ba12:	2201      	movs	r2, #1
  30ba14:	50c2      	str	r2, [r0, r3]
  30ba16:	468b      	mov	fp, r1
  30ba18:	4bac      	ldr	r3, [pc, #688]	(30bccc <_ZN18BulletTraceManagerC1Ev+0x2cc>)
  30ba1a:	44fb      	add	fp, pc
  30ba1c:	465a      	mov	r2, fp
  30ba1e:	58d3      	ldr	r3, [r2, r3]
  30ba20:	25c0      	movs	r5, #192
  30ba22:	00ad      	lsls	r5, r5, #2
  30ba24:	3308      	adds	r3, #8
  30ba26:	5143      	str	r3, [r0, r5]
  30ba28:	4ba9      	ldr	r3, [pc, #676]	(30bcd0 <_ZN18BulletTraceManagerC1Ev+0x2d0>)
  30ba2a:	b0a3      	sub	sp, #140
  30ba2c:	1c07      	adds	r7, r0, #0
  30ba2e:	58d1      	ldr	r1, [r2, r3]
  30ba30:	2400      	movs	r4, #0
  30ba32:	ae13      	add	r6, sp, #76
  30ba34:	698b      	ldr	r3, [r1, #24]
  30ba36:	69ca      	ldr	r2, [r1, #28]
  30ba38:	3104      	adds	r1, #4
  30ba3a:	6003      	str	r3, [r0, #0]
  30ba3c:	3b0c      	subs	r3, #12
  30ba3e:	681b      	ldr	r3, [r3, #0]
  30ba40:	50c2      	str	r2, [r0, r3]
  30ba42:	20fe      	movs	r0, #254
  30ba44:	aa0f      	add	r2, sp, #60
  30ba46:	0580      	lsls	r0, r0, #22
  30ba48:	ab16      	add	r3, sp, #88
  30ba4a:	60d0      	str	r0, [r2, #12]
  30ba4c:	605c      	str	r4, [r3, #4]
  30ba4e:	609c      	str	r4, [r3, #8]
  30ba50:	6054      	str	r4, [r2, #4]
  30ba52:	6094      	str	r4, [r2, #8]
  30ba54:	6070      	str	r0, [r6, #4]
  30ba56:	60b0      	str	r0, [r6, #8]
  30ba58:	9200      	str	r2, [sp, #0]
  30ba5a:	2201      	movs	r2, #1
  30ba5c:	9013      	str	r0, [sp, #76]
  30ba5e:	4252      	negs	r2, r2
  30ba60:	1c38      	adds	r0, r7, #0
  30ba62:	9416      	str	r4, [sp, #88]
  30ba64:	940f      	str	r4, [sp, #60]
  30ba66:	9601      	str	r6, [sp, #4]
  30ba68:	f0df f9d6 	bl	3eae18 <_ZN6glitch5scene10ISceneNodeC2EiRKNS_4core8vector3dIfEERKNS2_10quaternionES6_>
  30ba6c:	4b99      	ldr	r3, [pc, #612]	(30bcd4 <_ZN18BulletTraceManagerC1Ev+0x2d4>)
  30ba6e:	4659      	mov	r1, fp
  30ba70:	58cb      	ldr	r3, [r1, r3]
  30ba72:	21e0      	movs	r1, #224
  30ba74:	0049      	lsls	r1, r1, #1
  30ba76:	1c1a      	adds	r2, r3, #0
  30ba78:	321c      	adds	r2, #28
  30ba7a:	603a      	str	r2, [r7, #0]
  30ba7c:	3321      	adds	r3, #33
  30ba7e:	2296      	movs	r2, #150
  30ba80:	33ff      	adds	r3, #255
  30ba82:	0052      	lsls	r2, r2, #1
  30ba84:	517b      	str	r3, [r7, r5]
  30ba86:	18bb      	adds	r3, r7, r2
  30ba88:	2200      	movs	r2, #0
  30ba8a:	3238      	adds	r2, #56
  30ba8c:	601c      	str	r4, [r3, #0]
  30ba8e:	605c      	str	r4, [r3, #4]
  30ba90:	609c      	str	r4, [r3, #8]
  30ba92:	60dc      	str	r4, [r3, #12]
  30ba94:	611c      	str	r4, [r3, #16]
  30ba96:	615c      	str	r4, [r3, #20]
  30ba98:	619c      	str	r4, [r3, #24]
  30ba9a:	61dc      	str	r4, [r3, #28]
  30ba9c:	621c      	str	r4, [r3, #32]
  30ba9e:	3338      	adds	r3, #56
  30baa0:	428a      	cmp	r2, r1
  30baa2:	d1f2      	bne.n	30ba8a <_ZN18BulletTraceManagerC1Ev+0x8a>
  30baa4:	22bb      	movs	r2, #187
  30baa6:	2300      	movs	r3, #0
  30baa8:	0092      	lsls	r2, r2, #2
  30baaa:	50bb      	str	r3, [r7, r2]
  30baac:	22bc      	movs	r2, #188
  30baae:	0092      	lsls	r2, r2, #2
  30bab0:	50bb      	str	r3, [r7, r2]
  30bab2:	22bd      	movs	r2, #189
  30bab4:	0092      	lsls	r2, r2, #2
  30bab6:	50bb      	str	r3, [r7, r2]
  30bab8:	22be      	movs	r2, #190
  30baba:	0092      	lsls	r2, r2, #2
  30babc:	50bb      	str	r3, [r7, r2]
  30babe:	f776 fcad 	bl	28241c <_Z14GetVideoDriverv>
  30bac2:	ac21      	add	r4, sp, #132
  30bac4:	23dc      	movs	r3, #220
  30bac6:	58c1      	ldr	r1, [r0, r3]
  30bac8:	2202      	movs	r2, #2
  30baca:	1c20      	adds	r0, r4, #0
  30bacc:	f134 fb7c 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  30bad0:	9b21      	ldr	r3, [sp, #132]
  30bad2:	2200      	movs	r2, #0
  30bad4:	931b      	str	r3, [sp, #108]
  30bad6:	2b00      	cmp	r3, #0
  30bad8:	d003      	beq.n	30bae2 <_ZN18BulletTraceManagerC1Ev+0xe2>
  30bada:	681a      	ldr	r2, [r3, #0]
  30badc:	3201      	adds	r2, #1
  30bade:	601a      	str	r2, [r3, #0]
  30bae0:	9a1b      	ldr	r2, [sp, #108]
  30bae2:	23bc      	movs	r3, #188
  30bae4:	009b      	lsls	r3, r3, #2
  30bae6:	58f9      	ldr	r1, [r7, r3]
  30bae8:	a81b      	add	r0, sp, #108
  30baea:	911b      	str	r1, [sp, #108]
  30baec:	50fa      	str	r2, [r7, r3]
  30baee:	f778 f869 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30baf2:	1c20      	adds	r0, r4, #0
  30baf4:	f778 f866 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30baf8:	ab20      	add	r3, sp, #128
  30bafa:	4699      	mov	r9, r3
  30bafc:	2301      	movs	r3, #1
  30bafe:	425b      	negs	r3, r3
  30bb00:	4649      	mov	r1, r9
  30bb02:	2200      	movs	r2, #0
  30bb04:	708a      	strb	r2, [r1, #2]
  30bb06:	700b      	strb	r3, [r1, #0]
  30bb08:	704b      	strb	r3, [r1, #1]
  30bb0a:	70cb      	strb	r3, [r1, #3]
  30bb0c:	a91f      	add	r1, sp, #124
  30bb0e:	708a      	strb	r2, [r1, #2]
  30bb10:	700b      	strb	r3, [r1, #0]
  30bb12:	704b      	strb	r3, [r1, #1]
  30bb14:	70cb      	strb	r3, [r1, #3]
  30bb16:	4a70      	ldr	r2, [pc, #448]	(30bcd8 <_ZN18BulletTraceManagerC1Ev+0x2d8>)
  30bb18:	468a      	mov	sl, r1
  30bb1a:	a81e      	add	r0, sp, #120
  30bb1c:	2100      	movs	r1, #0
  30bb1e:	f11f fb3d 	bl	42b19c <_ZN6glitch5video14CVertexStreams8allocateEhj>
  30bb22:	9a1e      	ldr	r2, [sp, #120]
  30bb24:	2a00      	cmp	r2, #0
  30bb26:	d002      	beq.n	30bb2e <_ZN18BulletTraceManagerC1Ev+0x12e>
  30bb28:	6813      	ldr	r3, [r2, #0]
  30bb2a:	3301      	adds	r3, #1
  30bb2c:	6013      	str	r3, [r2, #0]
  30bb2e:	23bd      	movs	r3, #189
  30bb30:	009b      	lsls	r3, r3, #2
  30bb32:	58fc      	ldr	r4, [r7, r3]
  30bb34:	50fa      	str	r2, [r7, r3]
  30bb36:	2c00      	cmp	r4, #0
  30bb38:	d005      	beq.n	30bb46 <_ZN18BulletTraceManagerC1Ev+0x146>
  30bb3a:	6823      	ldr	r3, [r4, #0]
  30bb3c:	3b01      	subs	r3, #1
  30bb3e:	6023      	str	r3, [r4, #0]
  30bb40:	2b00      	cmp	r3, #0
  30bb42:	d100      	bne.n	30bb46 <_ZN18BulletTraceManagerC1Ev+0x146>
  30bb44:	e134      	b.n	30bdb0 <_ZN18BulletTraceManagerC1Ev+0x3b0>
  30bb46:	9c1e      	ldr	r4, [sp, #120]
  30bb48:	2c00      	cmp	r4, #0
  30bb4a:	d005      	beq.n	30bb58 <_ZN18BulletTraceManagerC1Ev+0x158>
  30bb4c:	6823      	ldr	r3, [r4, #0]
  30bb4e:	3b01      	subs	r3, #1
  30bb50:	6023      	str	r3, [r4, #0]
  30bb52:	2b00      	cmp	r3, #0
  30bb54:	d100      	bne.n	30bb58 <_ZN18BulletTraceManagerC1Ev+0x158>
  30bb56:	e124      	b.n	30bda2 <_ZN18BulletTraceManagerC1Ev+0x3a2>
  30bb58:	f776 fc60 	bl	28241c <_Z14GetVideoDriverv>
  30bb5c:	2300      	movs	r3, #0
  30bb5e:	6802      	ldr	r2, [r0, #0]
  30bb60:	9300      	str	r3, [sp, #0]
  30bb62:	9301      	str	r3, [sp, #4]
  30bb64:	2301      	movs	r3, #1
  30bb66:	9302      	str	r3, [sp, #8]
  30bb68:	1c01      	adds	r1, r0, #0
  30bb6a:	6d94      	ldr	r4, [r2, #88]
  30bb6c:	a81d      	add	r0, sp, #116
  30bb6e:	2200      	movs	r2, #0
  30bb70:	47a0      	blx	r4
  30bb72:	9a1d      	ldr	r2, [sp, #116]
  30bb74:	2a00      	cmp	r2, #0
  30bb76:	d002      	beq.n	30bb7e <_ZN18BulletTraceManagerC1Ev+0x17e>
  30bb78:	6853      	ldr	r3, [r2, #4]
  30bb7a:	3301      	adds	r3, #1
  30bb7c:	6053      	str	r3, [r2, #4]
  30bb7e:	23be      	movs	r3, #190
  30bb80:	009b      	lsls	r3, r3, #2
  30bb82:	58f8      	ldr	r0, [r7, r3]
  30bb84:	50fa      	str	r2, [r7, r3]
  30bb86:	2800      	cmp	r0, #0
  30bb88:	d001      	beq.n	30bb8e <_ZN18BulletTraceManagerC1Ev+0x18e>
  30bb8a:	f776 faaf 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bb8e:	981d      	ldr	r0, [sp, #116]
  30bb90:	2800      	cmp	r0, #0
  30bb92:	d001      	beq.n	30bb98 <_ZN18BulletTraceManagerC1Ev+0x198>
  30bb94:	f776 faaa 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bb98:	23be      	movs	r3, #190
  30bb9a:	009b      	lsls	r3, r3, #2
  30bb9c:	58fb      	ldr	r3, [r7, r3]
  30bb9e:	4698      	mov	r8, r3
  30bba0:	2b00      	cmp	r3, #0
  30bba2:	d100      	bne.n	30bba6 <_ZN18BulletTraceManagerC1Ev+0x1a6>
  30bba4:	e116      	b.n	30bdd4 <_ZN18BulletTraceManagerC1Ev+0x3d4>
  30bba6:	685b      	ldr	r3, [r3, #4]
  30bba8:	4642      	mov	r2, r8
  30bbaa:	3301      	adds	r3, #1
  30bbac:	6053      	str	r3, [r2, #4]
  30bbae:	23bd      	movs	r3, #189
  30bbb0:	009b      	lsls	r3, r3, #2
  30bbb2:	58f8      	ldr	r0, [r7, r3]
  30bbb4:	920b      	str	r2, [sp, #44]
  30bbb6:	6853      	ldr	r3, [r2, #4]
  30bbb8:	3301      	adds	r3, #1
  30bbba:	6053      	str	r3, [r2, #4]
  30bbbc:	aa0b      	add	r2, sp, #44
  30bbbe:	2300      	movs	r3, #0
  30bbc0:	6053      	str	r3, [r2, #4]
  30bbc2:	2306      	movs	r3, #6
  30bbc4:	6093      	str	r3, [r2, #8]
  30bbc6:	2303      	movs	r3, #3
  30bbc8:	1c01      	adds	r1, r0, #0
  30bbca:	8193      	strh	r3, [r2, #12]
  30bbcc:	2310      	movs	r3, #16
  30bbce:	81d3      	strh	r3, [r2, #14]
  30bbd0:	3114      	adds	r1, #20
  30bbd2:	f7ff fa75 	bl	30b0c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  30bbd6:	980b      	ldr	r0, [sp, #44]
  30bbd8:	2800      	cmp	r0, #0
  30bbda:	d001      	beq.n	30bbe0 <_ZN18BulletTraceManagerC1Ev+0x1e0>
  30bbdc:	f776 fa86 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bbe0:	23bd      	movs	r3, #189
  30bbe2:	009b      	lsls	r3, r3, #2
  30bbe4:	4641      	mov	r1, r8
  30bbe6:	58f8      	ldr	r0, [r7, r3]
  30bbe8:	9107      	str	r1, [sp, #28]
  30bbea:	2900      	cmp	r1, #0
  30bbec:	d002      	beq.n	30bbf4 <_ZN18BulletTraceManagerC1Ev+0x1f4>
  30bbee:	684b      	ldr	r3, [r1, #4]
  30bbf0:	3301      	adds	r3, #1
  30bbf2:	604b      	str	r3, [r1, #4]
  30bbf4:	aa07      	add	r2, sp, #28
  30bbf6:	230c      	movs	r3, #12
  30bbf8:	6053      	str	r3, [r2, #4]
  30bbfa:	2301      	movs	r3, #1
  30bbfc:	6093      	str	r3, [r2, #8]
  30bbfe:	2304      	movs	r3, #4
  30bc00:	1c01      	adds	r1, r0, #0
  30bc02:	8193      	strh	r3, [r2, #12]
  30bc04:	2310      	movs	r3, #16
  30bc06:	81d3      	strh	r3, [r2, #14]
  30bc08:	3124      	adds	r1, #36
  30bc0a:	f7ff fa59 	bl	30b0c0 <_ZN6glitch5video14CVertexStreams9setStreamEPNS0_13SVertexStreamERKNS0_17SVertexStreamDataEb.clone.3>
  30bc0e:	9807      	ldr	r0, [sp, #28]
  30bc10:	2800      	cmp	r0, #0
  30bc12:	d001      	beq.n	30bc18 <_ZN18BulletTraceManagerC1Ev+0x218>
  30bc14:	f776 fa6a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bc18:	23bd      	movs	r3, #189
  30bc1a:	009b      	lsls	r3, r3, #2
  30bc1c:	58fb      	ldr	r3, [r7, r3]
  30bc1e:	2218      	movs	r2, #24
  30bc20:	20c0      	movs	r0, #192
  30bc22:	609a      	str	r2, [r3, #8]
  30bc24:	4a2d      	ldr	r2, [pc, #180]	(30bcdc <_ZN18BulletTraceManagerC1Ev+0x2dc>)
  30bc26:	2302      	movs	r3, #2
  30bc28:	0040      	lsls	r0, r0, #1
  30bc2a:	1c11      	adds	r1, r2, #0
  30bc2c:	9204      	str	r2, [sp, #16]
  30bc2e:	4459      	add	r1, fp
  30bc30:	2231      	movs	r2, #49
  30bc32:	f775 fc75 	bl	281520 <_Z11CustomAllocjPKcii>
  30bc36:	21c0      	movs	r1, #192
  30bc38:	1c02      	adds	r2, r0, #0
  30bc3a:	0049      	lsls	r1, r1, #1
  30bc3c:	4640      	mov	r0, r8
  30bc3e:	2301      	movs	r3, #1
  30bc40:	f11f fd52 	bl	42b6e8 <_ZN6glitch5video7IBuffer5resetEjPvb>
  30bc44:	4641      	mov	r1, r8
  30bc46:	9119      	str	r1, [sp, #100]
  30bc48:	2900      	cmp	r1, #0
  30bc4a:	d002      	beq.n	30bc52 <_ZN18BulletTraceManagerC1Ev+0x252>
  30bc4c:	684b      	ldr	r3, [r1, #4]
  30bc4e:	3301      	adds	r3, #1
  30bc50:	604b      	str	r3, [r1, #4]
  30bc52:	4640      	mov	r0, r8
  30bc54:	2104      	movs	r1, #4
  30bc56:	f11f fc6b 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  30bc5a:	466a      	mov	r2, sp
  30bc5c:	3264      	adds	r2, #100
  30bc5e:	4653      	mov	r3, sl
  30bc60:	9205      	str	r2, [sp, #20]
  30bc62:	46c2      	mov	sl, r8
  30bc64:	6050      	str	r0, [r2, #4]
  30bc66:	46b8      	mov	r8, r7
  30bc68:	1c04      	adds	r4, r0, #0
  30bc6a:	2500      	movs	r5, #0
  30bc6c:	2600      	movs	r6, #0
  30bc6e:	1c1f      	adds	r7, r3, #0
  30bc70:	1c28      	adds	r0, r5, #0
  30bc72:	2103      	movs	r1, #3
  30bc74:	f773 e85c 	blx	27ed30 <_stack+0x1fed30>
  30bc78:	6026      	str	r6, [r4, #0]
  30bc7a:	6066      	str	r6, [r4, #4]
  30bc7c:	60a6      	str	r6, [r4, #8]
  30bc7e:	1c3b      	adds	r3, r7, #0
  30bc80:	2902      	cmp	r1, #2
  30bc82:	d000      	beq.n	30bc86 <_ZN18BulletTraceManagerC1Ev+0x286>
  30bc84:	464b      	mov	r3, r9
  30bc86:	1c20      	adds	r0, r4, #0
  30bc88:	300c      	adds	r0, #12
  30bc8a:	1c19      	adds	r1, r3, #0
  30bc8c:	2204      	movs	r2, #4
  30bc8e:	3501      	adds	r5, #1
  30bc90:	f773 e80c 	blx	27ecac <_stack+0x1fecac>
  30bc94:	3410      	adds	r4, #16
  30bc96:	2d18      	cmp	r5, #24
  30bc98:	d1ea      	bne.n	30bc70 <_ZN18BulletTraceManagerC1Ev+0x270>
  30bc9a:	9b04      	ldr	r3, [sp, #16]
  30bc9c:	223e      	movs	r2, #62
  30bc9e:	2020      	movs	r0, #32
  30bca0:	1c19      	adds	r1, r3, #0
  30bca2:	4459      	add	r1, fp
  30bca4:	2302      	movs	r3, #2
  30bca6:	f775 fc3b 	bl	281520 <_Z11CustomAllocjPKcii>
  30bcaa:	4b0d      	ldr	r3, [pc, #52]	(30bce0 <_ZN18BulletTraceManagerC1Ev+0x2e0>)
  30bcac:	490d      	ldr	r1, [pc, #52]	(30bce4 <_ZN18BulletTraceManagerC1Ev+0x2e4>)
  30bcae:	4a0e      	ldr	r2, [pc, #56]	(30bce8 <_ZN18BulletTraceManagerC1Ev+0x2e8>)
  30bcb0:	25bf      	movs	r5, #191
  30bcb2:	4647      	mov	r7, r8
  30bcb4:	00ad      	lsls	r5, r5, #2
  30bcb6:	445b      	add	r3, fp
  30bcb8:	46d0      	mov	r8, sl
  30bcba:	5178      	str	r0, [r7, r5]
  30bcbc:	1c06      	adds	r6, r0, #0
  30bcbe:	2400      	movs	r4, #0
  30bcc0:	4689      	mov	r9, r1
  30bcc2:	4692      	mov	sl, r2
  30bcc4:	9304      	str	r3, [sp, #16]
  30bcc6:	e012      	b.n	30bcee <_ZN18BulletTraceManagerC1Ev+0x2ee>
  30bcc8:	0036816a 	.word	0x0036816a
  30bccc:	00001f2c 	.word	0x00001f2c
  30bcd0:	00002e18 	.word	0x00002e18
  30bcd4:	000031a4 	.word	0x000031a4
  30bcd8:	00040001 	.word	0x00040001
  30bcdc:	fff48f2c 	.word	0xfff48f2c
  30bce0:	fff46a58 	.word	0xfff46a58
  30bce4:	00003310 	.word	0x00003310
  30bce8:	000179bc 	.word	0x000179bc
  30bcec:	597e      	ldr	r6, [r7, r5]
  30bcee:	f776 fb8b 	bl	282408 <_ZN11Application11GetInstanceEv>
  30bcf2:	4652      	mov	r2, sl
  30bcf4:	5883      	ldr	r3, [r0, r2]
  30bcf6:	4659      	mov	r1, fp
  30bcf8:	4449      	add	r1, r9
  30bcfa:	2201      	movs	r2, #1
  30bcfc:	6918      	ldr	r0, [r3, #16]
  30bcfe:	680b      	ldr	r3, [r1, #0]
  30bd00:	9904      	ldr	r1, [sp, #16]
  30bd02:	f169 fea3 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  30bd06:	5130      	str	r0, [r6, r4]
  30bd08:	597b      	ldr	r3, [r7, r5]
  30bd0a:	2100      	movs	r1, #0
  30bd0c:	5918      	ldr	r0, [r3, r4]
  30bd0e:	6803      	ldr	r3, [r0, #0]
  30bd10:	6c9b      	ldr	r3, [r3, #72]
  30bd12:	4798      	blx	r3
  30bd14:	f776 fb78 	bl	282408 <_ZN11Application11GetInstanceEv>
  30bd18:	4652      	mov	r2, sl
  30bd1a:	5883      	ldr	r3, [r0, r2]
  30bd1c:	597a      	ldr	r2, [r7, r5]
  30bd1e:	69db      	ldr	r3, [r3, #28]
  30bd20:	5911      	ldr	r1, [r2, r4]
  30bd22:	3404      	adds	r4, #4
  30bd24:	6858      	ldr	r0, [r3, #4]
  30bd26:	6803      	ldr	r3, [r0, #0]
  30bd28:	6ddb      	ldr	r3, [r3, #92]
  30bd2a:	4798      	blx	r3
  30bd2c:	2c20      	cmp	r4, #32
  30bd2e:	d1dd      	bne.n	30bcec <_ZN18BulletTraceManagerC1Ev+0x2ec>
  30bd30:	2300      	movs	r3, #0
  30bd32:	9805      	ldr	r0, [sp, #20]
  30bd34:	a91c      	add	r1, sp, #112
  30bd36:	931c      	str	r3, [sp, #112]
  30bd38:	f7ff f9e0 	bl	30b0fc <_ZN6glitch5video6detail14SMapBufferBaseINS0_19E_BUFFER_MAP_ACCESSELS3_4EE5resetERKN5boost13intrusive_ptrINS0_7IBufferEEES3_.clone.0>
  30bd3c:	981c      	ldr	r0, [sp, #112]
  30bd3e:	2800      	cmp	r0, #0
  30bd40:	d001      	beq.n	30bd46 <_ZN18BulletTraceManagerC1Ev+0x346>
  30bd42:	f776 f9d3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bd46:	4641      	mov	r1, r8
  30bd48:	7d8b      	ldrb	r3, [r1, #22]
  30bd4a:	071a      	lsls	r2, r3, #28
  30bd4c:	d501      	bpl.n	30bd52 <_ZN18BulletTraceManagerC1Ev+0x352>
  30bd4e:	0799      	lsls	r1, r3, #30
  30bd50:	d508      	bpl.n	30bd64 <_ZN18BulletTraceManagerC1Ev+0x364>
  30bd52:	4642      	mov	r2, r8
  30bd54:	7d53      	ldrb	r3, [r2, #21]
  30bd56:	2b04      	cmp	r3, #4
  30bd58:	d004      	beq.n	30bd64 <_ZN18BulletTraceManagerC1Ev+0x364>
  30bd5a:	6813      	ldr	r3, [r2, #0]
  30bd5c:	4640      	mov	r0, r8
  30bd5e:	2100      	movs	r1, #0
  30bd60:	699b      	ldr	r3, [r3, #24]
  30bd62:	4798      	blx	r3
  30bd64:	9905      	ldr	r1, [sp, #20]
  30bd66:	684b      	ldr	r3, [r1, #4]
  30bd68:	2b00      	cmp	r3, #0
  30bd6a:	d00a      	beq.n	30bd82 <_ZN18BulletTraceManagerC1Ev+0x382>
  30bd6c:	9c19      	ldr	r4, [sp, #100]
  30bd6e:	221f      	movs	r2, #31
  30bd70:	7de3      	ldrb	r3, [r4, #23]
  30bd72:	1c19      	adds	r1, r3, #0
  30bd74:	4011      	ands	r1, r2
  30bd76:	2901      	cmp	r1, #1
  30bd78:	d921      	bls.n	30bdbe <_ZN18BulletTraceManagerC1Ev+0x3be>
  30bd7a:	3901      	subs	r1, #1
  30bd7c:	4393      	bics	r3, r2
  30bd7e:	430b      	orrs	r3, r1
  30bd80:	75e3      	strb	r3, [r4, #23]
  30bd82:	9819      	ldr	r0, [sp, #100]
  30bd84:	2800      	cmp	r0, #0
  30bd86:	d001      	beq.n	30bd8c <_ZN18BulletTraceManagerC1Ev+0x38c>
  30bd88:	f776 f9b0 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bd8c:	4640      	mov	r0, r8
  30bd8e:	f776 f9ad 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30bd92:	b023      	add	sp, #140
  30bd94:	1c38      	adds	r0, r7, #0
  30bd96:	bc3c      	pop	{r2, r3, r4, r5}
  30bd98:	4690      	mov	r8, r2
  30bd9a:	4699      	mov	r9, r3
  30bd9c:	46a2      	mov	sl, r4
  30bd9e:	46ab      	mov	fp, r5
  30bda0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30bda2:	1c20      	adds	r0, r4, #0
  30bda4:	f11e fea2 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30bda8:	1c20      	adds	r0, r4, #0
  30bdaa:	f775 fb3b 	bl	281424 <_ZdlPv>
  30bdae:	e6d3      	b.n	30bb58 <_ZN18BulletTraceManagerC1Ev+0x158>
  30bdb0:	1c20      	adds	r0, r4, #0
  30bdb2:	f11e fe9b 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30bdb6:	1c20      	adds	r0, r4, #0
  30bdb8:	f775 fb34 	bl	281424 <_ZdlPv>
  30bdbc:	e6c3      	b.n	30bb46 <_ZN18BulletTraceManagerC1Ev+0x146>
  30bdbe:	7da3      	ldrb	r3, [r4, #22]
  30bdc0:	069a      	lsls	r2, r3, #26
  30bdc2:	d402      	bmi.n	30bdca <_ZN18BulletTraceManagerC1Ev+0x3ca>
  30bdc4:	2300      	movs	r3, #0
  30bdc6:	75e3      	strb	r3, [r4, #23]
  30bdc8:	e7db      	b.n	30bd82 <_ZN18BulletTraceManagerC1Ev+0x382>
  30bdca:	6823      	ldr	r3, [r4, #0]
  30bdcc:	1c20      	adds	r0, r4, #0
  30bdce:	6a5b      	ldr	r3, [r3, #36]
  30bdd0:	4798      	blx	r3
  30bdd2:	e7f7      	b.n	30bdc4 <_ZN18BulletTraceManagerC1Ev+0x3c4>
  30bdd4:	23bd      	movs	r3, #189
  30bdd6:	009b      	lsls	r3, r3, #2
  30bdd8:	58f8      	ldr	r0, [r7, r3]
  30bdda:	4643      	mov	r3, r8
  30bddc:	930b      	str	r3, [sp, #44]
  30bdde:	e6ed      	b.n	30bbbc <_ZN18BulletTraceManagerC1Ev+0x1bc>
