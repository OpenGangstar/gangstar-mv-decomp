/* _ZN12SoundManagerC1Ev
 * SoundManager::SoundManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65337
 * Address: 0x0036fd29  Size: 0x390
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65337
 * Status: analysis listing
 */

0036fd28 <_ZN12SoundManagerC1Ev>:
  36fd28:	b5f0      	push	{r4, r5, r6, r7, lr}
  36fd2a:	465f      	mov	r7, fp
  36fd2c:	4656      	mov	r6, sl
  36fd2e:	464d      	mov	r5, r9
  36fd30:	4644      	mov	r4, r8
  36fd32:	b4f0      	push	{r4, r5, r6, r7}
  36fd34:	49ca      	ldr	r1, [pc, #808]	(370060 <_ZN12SoundManagerC1Ev+0x338>)
  36fd36:	4bcb      	ldr	r3, [pc, #812]	(370064 <_ZN12SoundManagerC1Ev+0x33c>)
  36fd38:	2501      	movs	r5, #1
  36fd3a:	4688      	mov	r8, r1
  36fd3c:	44f8      	add	r8, pc
  36fd3e:	4642      	mov	r2, r8
  36fd40:	58d3      	ldr	r3, [r2, r3]
  36fd42:	426d      	negs	r5, r5
  36fd44:	2400      	movs	r4, #0
  36fd46:	3308      	adds	r3, #8
  36fd48:	6003      	str	r3, [r0, #0]
  36fd4a:	238a      	movs	r3, #138
  36fd4c:	009b      	lsls	r3, r3, #2
  36fd4e:	50c5      	str	r5, [r0, r3]
  36fd50:	238b      	movs	r3, #139
  36fd52:	009b      	lsls	r3, r3, #2
  36fd54:	50c4      	str	r4, [r0, r3]
  36fd56:	238c      	movs	r3, #140
  36fd58:	009b      	lsls	r3, r3, #2
  36fd5a:	50c4      	str	r4, [r0, r3]
  36fd5c:	238d      	movs	r3, #141
  36fd5e:	009b      	lsls	r3, r3, #2
  36fd60:	2200      	movs	r2, #0
  36fd62:	50c2      	str	r2, [r0, r3]
  36fd64:	238e      	movs	r3, #142
  36fd66:	2202      	movs	r2, #2
  36fd68:	009b      	lsls	r3, r3, #2
  36fd6a:	4252      	negs	r2, r2
  36fd6c:	50c2      	str	r2, [r0, r3]
  36fd6e:	4bbe      	ldr	r3, [pc, #760]	(370068 <_ZN12SoundManagerC1Ev+0x340>)
  36fd70:	4646      	mov	r6, r8
  36fd72:	1c07      	adds	r7, r0, #0
  36fd74:	58f3      	ldr	r3, [r6, r3]
  36fd76:	6084      	str	r4, [r0, #8]
  36fd78:	60c4      	str	r4, [r0, #12]
  36fd7a:	681a      	ldr	r2, [r3, #0]
  36fd7c:	6104      	str	r4, [r0, #16]
  36fd7e:	6204      	str	r4, [r0, #32]
  36fd80:	6858      	ldr	r0, [r3, #4]
  36fd82:	689b      	ldr	r3, [r3, #8]
  36fd84:	49b9      	ldr	r1, [pc, #740]	(37006c <_ZN12SoundManagerC1Ev+0x344>)
  36fd86:	1880      	adds	r0, r0, r2
  36fd88:	18c0      	adds	r0, r0, r3
  36fd8a:	2390      	movs	r3, #144
  36fd8c:	009b      	lsls	r3, r3, #2
  36fd8e:	50f8      	str	r0, [r7, r3]
  36fd90:	4689      	mov	r9, r1
  36fd92:	2391      	movs	r3, #145
  36fd94:	46c2      	mov	sl, r8
  36fd96:	009b      	lsls	r3, r3, #2
  36fd98:	44ca      	add	sl, r9
  36fd9a:	b087      	sub	sp, #28
  36fd9c:	4651      	mov	r1, sl
  36fd9e:	4ab4      	ldr	r2, [pc, #720]	(370070 <_ZN12SoundManagerC1Ev+0x348>)
  36fda0:	50f8      	str	r0, [r7, r3]
  36fda2:	2302      	movs	r3, #2
  36fda4:	0080      	lsls	r0, r0, #2
  36fda6:	f711 fbbb 	bl	281520 <_Z11CustomAllocjPKcii>
  36fdaa:	2392      	movs	r3, #146
  36fdac:	009b      	lsls	r3, r3, #2
  36fdae:	50f8      	str	r0, [r7, r3]
  36fdb0:	2393      	movs	r3, #147
  36fdb2:	009b      	lsls	r3, r3, #2
  36fdb4:	54fc      	strb	r4, [r7, r3]
  36fdb6:	2396      	movs	r3, #150
  36fdb8:	009b      	lsls	r3, r3, #2
  36fdba:	50fd      	str	r5, [r7, r3]
  36fdbc:	2695      	movs	r6, #149
  36fdbe:	2397      	movs	r3, #151
  36fdc0:	009b      	lsls	r3, r3, #2
  36fdc2:	00b6      	lsls	r6, r6, #2
  36fdc4:	51bc      	str	r4, [r7, r6]
  36fdc6:	18f8      	adds	r0, r7, r3
  36fdc8:	f7fd ff32 	bl	36dc30 <_ZN22RadioStationControllerC1Ev>
  36fdcc:	239f      	movs	r3, #159
  36fdce:	009b      	lsls	r3, r3, #2
  36fdd0:	54fc      	strb	r4, [r7, r3]
  36fdd2:	4ba8      	ldr	r3, [pc, #672]	(370074 <_ZN12SoundManagerC1Ev+0x34c>)
  36fdd4:	4da8      	ldr	r5, [pc, #672]	(370078 <_ZN12SoundManagerC1Ev+0x350>)
  36fdd6:	1c38      	adds	r0, r7, #0
  36fdd8:	54fc      	strb	r4, [r7, r3]
  36fdda:	f7fe fad3 	bl	36e384 <_ZN12SoundManager17_resetFrequenciesEv>
  36fdde:	46ab      	mov	fp, r5
  36fde0:	4640      	mov	r0, r8
  36fde2:	4458      	add	r0, fp
  36fde4:	6803      	ldr	r3, [r0, #0]
  36fde6:	49a5      	ldr	r1, [pc, #660]	(37007c <_ZN12SoundManagerC1Ev+0x354>)
  36fde8:	627c      	str	r4, [r7, #36]
  36fdea:	6818      	ldr	r0, [r3, #0]
  36fdec:	9101      	str	r1, [sp, #4]
  36fdee:	2200      	movs	r2, #0
  36fdf0:	4441      	add	r1, r8
  36fdf2:	2300      	movs	r3, #0
  36fdf4:	f711 fe3e 	bl	281a74 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>
  36fdf8:	1c04      	adds	r4, r0, #0
  36fdfa:	51b8      	str	r0, [r7, r6]
  36fdfc:	0080      	lsls	r0, r0, #2
  36fdfe:	1900      	adds	r0, r0, r4
  36fe00:	3001      	adds	r0, #1
  36fe02:	2302      	movs	r3, #2
  36fe04:	00c0      	lsls	r0, r0, #3
  36fe06:	4651      	mov	r1, sl
  36fe08:	4a9d      	ldr	r2, [pc, #628]	(370080 <_ZN12SoundManagerC1Ev+0x358>)
  36fe0a:	f711 fb89 	bl	281520 <_Z11CustomAllocjPKcii>
  36fe0e:	2328      	movs	r3, #40
  36fe10:	6003      	str	r3, [r0, #0]
  36fe12:	6044      	str	r4, [r0, #4]
  36fe14:	3008      	adds	r0, #8
  36fe16:	4684      	mov	ip, r0
  36fe18:	2c00      	cmp	r4, #0
  36fe1a:	d017      	beq.n	36fe4c <_ZN12SoundManagerC1Ev+0x124>
  36fe1c:	4d99      	ldr	r5, [pc, #612]	(370084 <_ZN12SoundManagerC1Ev+0x35c>)
  36fe1e:	1c03      	adds	r3, r0, #0
  36fe20:	4640      	mov	r0, r8
  36fe22:	46aa      	mov	sl, r5
  36fe24:	4450      	add	r0, sl
  36fe26:	6800      	ldr	r0, [r0, #0]
  36fe28:	2100      	movs	r1, #0
  36fe2a:	2501      	movs	r5, #1
  36fe2c:	426d      	negs	r5, r5
  36fe2e:	17ee      	asrs	r6, r5, #31
  36fe30:	2200      	movs	r2, #0
  36fe32:	3008      	adds	r0, #8
  36fe34:	3101      	adds	r1, #1
  36fe36:	609d      	str	r5, [r3, #8]
  36fe38:	60de      	str	r6, [r3, #12]
  36fe3a:	611a      	str	r2, [r3, #16]
  36fe3c:	615a      	str	r2, [r3, #20]
  36fe3e:	619a      	str	r2, [r3, #24]
  36fe40:	61da      	str	r2, [r3, #28]
  36fe42:	621a      	str	r2, [r3, #32]
  36fe44:	6018      	str	r0, [r3, #0]
  36fe46:	3328      	adds	r3, #40
  36fe48:	428c      	cmp	r4, r1
  36fe4a:	d1f3      	bne.n	36fe34 <_ZN12SoundManagerC1Ev+0x10c>
  36fe4c:	2495      	movs	r4, #149
  36fe4e:	00a4      	lsls	r4, r4, #2
  36fe50:	5938      	ldr	r0, [r7, r4]
  36fe52:	4645      	mov	r5, r8
  36fe54:	4661      	mov	r1, ip
  36fe56:	444d      	add	r5, r9
  36fe58:	61b9      	str	r1, [r7, #24]
  36fe5a:	4a8b      	ldr	r2, [pc, #556]	(370088 <_ZN12SoundManagerC1Ev+0x360>)
  36fe5c:	1c29      	adds	r1, r5, #0
  36fe5e:	2302      	movs	r3, #2
  36fe60:	0100      	lsls	r0, r0, #4
  36fe62:	f711 fb5d 	bl	281520 <_Z11CustomAllocjPKcii>
  36fe66:	593c      	ldr	r4, [r7, r4]
  36fe68:	61f8      	str	r0, [r7, #28]
  36fe6a:	2302      	movs	r3, #2
  36fe6c:	00e0      	lsls	r0, r4, #3
  36fe6e:	1b00      	subs	r0, r0, r4
  36fe70:	3001      	adds	r0, #1
  36fe72:	00c0      	lsls	r0, r0, #3
  36fe74:	1c29      	adds	r1, r5, #0
  36fe76:	4a85      	ldr	r2, [pc, #532]	(37008c <_ZN12SoundManagerC1Ev+0x364>)
  36fe78:	f711 fb52 	bl	281520 <_Z11CustomAllocjPKcii>
  36fe7c:	2338      	movs	r3, #56
  36fe7e:	6003      	str	r3, [r0, #0]
  36fe80:	6044      	str	r4, [r0, #4]
  36fe82:	3008      	adds	r0, #8
  36fe84:	4681      	mov	r9, r0
  36fe86:	2c00      	cmp	r4, #0
  36fe88:	d020      	beq.n	36fecc <_ZN12SoundManagerC1Ev+0x1a4>
  36fe8a:	4d7e      	ldr	r5, [pc, #504]	(370084 <_ZN12SoundManagerC1Ev+0x35c>)
  36fe8c:	2601      	movs	r6, #1
  36fe8e:	1c03      	adds	r3, r0, #0
  36fe90:	46aa      	mov	sl, r5
  36fe92:	4270      	negs	r0, r6
  36fe94:	4646      	mov	r6, r8
  36fe96:	4456      	add	r6, sl
  36fe98:	6835      	ldr	r5, [r6, #0]
  36fe9a:	4684      	mov	ip, r0
  36fe9c:	2100      	movs	r1, #0
  36fe9e:	1c28      	adds	r0, r5, #0
  36fea0:	2200      	movs	r2, #0
  36fea2:	3008      	adds	r0, #8
  36fea4:	4665      	mov	r5, ip
  36fea6:	605d      	str	r5, [r3, #4]
  36fea8:	3101      	adds	r1, #1
  36feaa:	2501      	movs	r5, #1
  36feac:	426d      	negs	r5, r5
  36feae:	17ee      	asrs	r6, r5, #31
  36feb0:	601a      	str	r2, [r3, #0]
  36feb2:	609a      	str	r2, [r3, #8]
  36feb4:	619d      	str	r5, [r3, #24]
  36feb6:	61de      	str	r6, [r3, #28]
  36feb8:	621a      	str	r2, [r3, #32]
  36feba:	625a      	str	r2, [r3, #36]
  36febc:	629a      	str	r2, [r3, #40]
  36febe:	62da      	str	r2, [r3, #44]
  36fec0:	631a      	str	r2, [r3, #48]
  36fec2:	6118      	str	r0, [r3, #16]
  36fec4:	731a      	strb	r2, [r3, #12]
  36fec6:	3338      	adds	r3, #56
  36fec8:	42a1      	cmp	r1, r4
  36feca:	d1eb      	bne.n	36fea4 <_ZN12SoundManagerC1Ev+0x17c>
  36fecc:	2394      	movs	r3, #148
  36fece:	009b      	lsls	r3, r3, #2
  36fed0:	464e      	mov	r6, r9
  36fed2:	50fe      	str	r6, [r7, r3]
  36fed4:	ac02      	add	r4, sp, #8
  36fed6:	2300      	movs	r3, #0
  36fed8:	2295      	movs	r2, #149
  36feda:	6063      	str	r3, [r4, #4]
  36fedc:	60a3      	str	r3, [r4, #8]
  36fede:	9302      	str	r3, [sp, #8]
  36fee0:	0092      	lsls	r2, r2, #2
  36fee2:	58b9      	ldr	r1, [r7, r2]
  36fee4:	1c20      	adds	r0, r4, #0
  36fee6:	aa05      	add	r2, sp, #20
  36fee8:	9305      	str	r3, [sp, #20]
  36feea:	f76c feff 	bl	2dccec <_ZNSt6vectorIi13GameAllocatorIiEE6resizeEjRKi>
  36feee:	4640      	mov	r0, r8
  36fef0:	4458      	add	r0, fp
  36fef2:	6803      	ldr	r3, [r0, #0]
  36fef4:	9a02      	ldr	r2, [sp, #8]
  36fef6:	4d66      	ldr	r5, [pc, #408]	(370090 <_ZN12SoundManagerC1Ev+0x368>)
  36fef8:	6818      	ldr	r0, [r3, #0]
  36fefa:	9b01      	ldr	r3, [sp, #4]
  36fefc:	46aa      	mov	sl, r5
  36fefe:	4646      	mov	r6, r8
  36ff00:	1c19      	adds	r1, r3, #0
  36ff02:	6863      	ldr	r3, [r4, #4]
  36ff04:	4441      	add	r1, r8
  36ff06:	4456      	add	r6, sl
  36ff08:	1a9b      	subs	r3, r3, r2
  36ff0a:	109b      	asrs	r3, r3, #2
  36ff0c:	f711 fdb2 	bl	281a74 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>
  36ff10:	9a02      	ldr	r2, [sp, #8]
  36ff12:	2396      	movs	r3, #150
  36ff14:	009b      	lsls	r3, r3, #2
  36ff16:	6812      	ldr	r2, [r2, #0]
  36ff18:	6835      	ldr	r5, [r6, #0]
  36ff1a:	2400      	movs	r4, #0
  36ff1c:	50fa      	str	r2, [r7, r3]
  36ff1e:	2301      	movs	r3, #1
  36ff20:	425b      	negs	r3, r3
  36ff22:	4a5c      	ldr	r2, [pc, #368]	(370094 <_ZN12SoundManagerC1Ev+0x36c>)
  36ff24:	617b      	str	r3, [r7, #20]
  36ff26:	23a1      	movs	r3, #161
  36ff28:	009b      	lsls	r3, r3, #2
  36ff2a:	50fa      	str	r2, [r7, r3]
  36ff2c:	23a2      	movs	r3, #162
  36ff2e:	22ca      	movs	r2, #202
  36ff30:	009b      	lsls	r3, r3, #2
  36ff32:	00d2      	lsls	r2, r2, #3
  36ff34:	50fa      	str	r2, [r7, r3]
  36ff36:	4a58      	ldr	r2, [pc, #352]	(370098 <_ZN12SoundManagerC1Ev+0x370>)
  36ff38:	23a3      	movs	r3, #163
  36ff3a:	009b      	lsls	r3, r3, #2
  36ff3c:	50fa      	str	r2, [r7, r3]
  36ff3e:	23a4      	movs	r3, #164
  36ff40:	009b      	lsls	r3, r3, #2
  36ff42:	320d      	adds	r2, #13
  36ff44:	50fa      	str	r2, [r7, r3]
  36ff46:	23a5      	movs	r3, #165
  36ff48:	009b      	lsls	r3, r3, #2
  36ff4a:	3201      	adds	r2, #1
  36ff4c:	50fa      	str	r2, [r7, r3]
  36ff4e:	23a6      	movs	r3, #166
  36ff50:	009b      	lsls	r3, r3, #2
  36ff52:	3203      	adds	r2, #3
  36ff54:	50fa      	str	r2, [r7, r3]
  36ff56:	23a7      	movs	r3, #167
  36ff58:	009b      	lsls	r3, r3, #2
  36ff5a:	3201      	adds	r2, #1
  36ff5c:	50fa      	str	r2, [r7, r3]
  36ff5e:	23a8      	movs	r3, #168
  36ff60:	22cd      	movs	r2, #205
  36ff62:	009b      	lsls	r3, r3, #2
  36ff64:	00d2      	lsls	r2, r2, #3
  36ff66:	50fa      	str	r2, [r7, r3]
  36ff68:	4a4c      	ldr	r2, [pc, #304]	(37009c <_ZN12SoundManagerC1Ev+0x374>)
  36ff6a:	23a9      	movs	r3, #169
  36ff6c:	009b      	lsls	r3, r3, #2
  36ff6e:	50fa      	str	r2, [r7, r3]
  36ff70:	23aa      	movs	r3, #170
  36ff72:	009b      	lsls	r3, r3, #2
  36ff74:	320b      	adds	r2, #11
  36ff76:	50fa      	str	r2, [r7, r3]
  36ff78:	23ab      	movs	r3, #171
  36ff7a:	009b      	lsls	r3, r3, #2
  36ff7c:	3201      	adds	r2, #1
  36ff7e:	50fa      	str	r2, [r7, r3]
  36ff80:	23ac      	movs	r3, #172
  36ff82:	22d0      	movs	r2, #208
  36ff84:	009b      	lsls	r3, r3, #2
  36ff86:	00d2      	lsls	r2, r2, #3
  36ff88:	50fa      	str	r2, [r7, r3]
  36ff8a:	4a45      	ldr	r2, [pc, #276]	(3700a0 <_ZN12SoundManagerC1Ev+0x378>)
  36ff8c:	23ad      	movs	r3, #173
  36ff8e:	009b      	lsls	r3, r3, #2
  36ff90:	50fa      	str	r2, [r7, r3]
  36ff92:	23ae      	movs	r3, #174
  36ff94:	009b      	lsls	r3, r3, #2
  36ff96:	320d      	adds	r2, #13
  36ff98:	50fa      	str	r2, [r7, r3]
  36ff9a:	23af      	movs	r3, #175
  36ff9c:	009b      	lsls	r3, r3, #2
  36ff9e:	3201      	adds	r2, #1
  36ffa0:	50fa      	str	r2, [r7, r3]
  36ffa2:	23b0      	movs	r3, #176
  36ffa4:	009b      	lsls	r3, r3, #2
  36ffa6:	320d      	adds	r2, #13
  36ffa8:	50fa      	str	r2, [r7, r3]
  36ffaa:	23b1      	movs	r3, #177
  36ffac:	009b      	lsls	r3, r3, #2
  36ffae:	3201      	adds	r2, #1
  36ffb0:	50fa      	str	r2, [r7, r3]
  36ffb2:	23b2      	movs	r3, #178
  36ffb4:	009b      	lsls	r3, r3, #2
  36ffb6:	320c      	adds	r2, #12
  36ffb8:	50fa      	str	r2, [r7, r3]
  36ffba:	23b3      	movs	r3, #179
  36ffbc:	009b      	lsls	r3, r3, #2
  36ffbe:	3201      	adds	r2, #1
  36ffc0:	50fa      	str	r2, [r7, r3]
  36ffc2:	23b4      	movs	r3, #180
  36ffc4:	009b      	lsls	r3, r3, #2
  36ffc6:	320b      	adds	r2, #11
  36ffc8:	50fa      	str	r2, [r7, r3]
  36ffca:	23b5      	movs	r3, #181
  36ffcc:	009b      	lsls	r3, r3, #2
  36ffce:	3201      	adds	r2, #1
  36ffd0:	50fa      	str	r2, [r7, r3]
  36ffd2:	23b6      	movs	r3, #182
  36ffd4:	009b      	lsls	r3, r3, #2
  36ffd6:	320f      	adds	r2, #15
  36ffd8:	50fa      	str	r2, [r7, r3]
  36ffda:	23b7      	movs	r3, #183
  36ffdc:	009b      	lsls	r3, r3, #2
  36ffde:	3201      	adds	r2, #1
  36ffe0:	50fa      	str	r2, [r7, r3]
  36ffe2:	23b8      	movs	r3, #184
  36ffe4:	22d9      	movs	r2, #217
  36ffe6:	009b      	lsls	r3, r3, #2
  36ffe8:	00d2      	lsls	r2, r2, #3
  36ffea:	50fa      	str	r2, [r7, r3]
  36ffec:	23a0      	movs	r3, #160
  36ffee:	009b      	lsls	r3, r3, #2
  36fff0:	220a      	movs	r2, #10
  36fff2:	50fa      	str	r2, [r7, r3]
  36fff4:	4e2b      	ldr	r6, [pc, #172]	(3700a4 <_ZN12SoundManagerC1Ev+0x37c>)
  36fff6:	e003      	b.n	370000 <_ZN12SoundManagerC1Ev+0x2d8>
  36fff8:	3401      	adds	r4, #1
  36fffa:	3502      	adds	r5, #2
  36fffc:	42b4      	cmp	r4, r6
  36fffe:	d00b      	beq.n	370018 <_ZN12SoundManagerC1Ev+0x2f0>
  370000:	2000      	movs	r0, #0
  370002:	5e2b      	ldrsh	r3, [r5, r0]
  370004:	2b02      	cmp	r3, #2
  370006:	d1f7      	bne.n	36fff8 <_ZN12SoundManagerC1Ev+0x2d0>
  370008:	1c20      	adds	r0, r4, #0
  37000a:	2102      	movs	r1, #2
  37000c:	3401      	adds	r4, #1
  37000e:	f003 fe77 	bl	373d00 <nativeLoadSound>
  370012:	3502      	adds	r5, #2
  370014:	42b4      	cmp	r4, r6
  370016:	d1f3      	bne.n	370000 <_ZN12SoundManagerC1Ev+0x2d8>
  370018:	4641      	mov	r1, r8
  37001a:	4451      	add	r1, sl
  37001c:	680d      	ldr	r5, [r1, #0]
  37001e:	4a22      	ldr	r2, [pc, #136]	(3700a8 <_ZN12SoundManagerC1Ev+0x380>)
  370020:	4c22      	ldr	r4, [pc, #136]	(3700ac <_ZN12SoundManagerC1Ev+0x384>)
  370022:	4e23      	ldr	r6, [pc, #140]	(3700b0 <_ZN12SoundManagerC1Ev+0x388>)
  370024:	18ad      	adds	r5, r5, r2
  370026:	2300      	movs	r3, #0
  370028:	5ee9      	ldrsh	r1, [r5, r3]
  37002a:	1c20      	adds	r0, r4, #0
  37002c:	3401      	adds	r4, #1
  37002e:	f003 fe67 	bl	373d00 <nativeLoadSound>
  370032:	3502      	adds	r5, #2
  370034:	42b4      	cmp	r4, r6
  370036:	d1f6      	bne.n	370026 <_ZN12SoundManagerC1Ev+0x2fe>
  370038:	238f      	movs	r3, #143
  37003a:	009b      	lsls	r3, r3, #2
  37003c:	2200      	movs	r2, #0
  37003e:	54fa      	strb	r2, [r7, r3]
  370040:	4b1c      	ldr	r3, [pc, #112]	(3700b4 <_ZN12SoundManagerC1Ev+0x38c>)
  370042:	54fa      	strb	r2, [r7, r3]
  370044:	9802      	ldr	r0, [sp, #8]
  370046:	2800      	cmp	r0, #0
  370048:	d002      	beq.n	370050 <_ZN12SoundManagerC1Ev+0x328>
  37004a:	2100      	movs	r1, #0
  37004c:	f711 f9b4 	bl	2813b8 <_Z10CustomFreePvi>
  370050:	b007      	add	sp, #28
  370052:	1c38      	adds	r0, r7, #0
  370054:	bc3c      	pop	{r2, r3, r4, r5}
  370056:	4690      	mov	r8, r2
  370058:	4699      	mov	r9, r3
  37005a:	46a2      	mov	sl, r4
  37005c:	46ab      	mov	fp, r5
  37005e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  370060:	00303e48 	.word	0x00303e48
  370064:	000035ec 	.word	0x000035ec
  370068:	00002e40 	.word	0x00002e40
  37006c:	fff51844 	.word	0xfff51844
  370070:	00001bea 	.word	0x00001bea
  370074:	0000027d 	.word	0x0000027d
  370078:	00002900 	.word	0x00002900
  37007c:	fff87614 	.word	0xfff87614
  370080:	00001bfb 	.word	0x00001bfb
  370084:	000012cc 	.word	0x000012cc
  370088:	00001bfc 	.word	0x00001bfc
  37008c:	00001bfe 	.word	0x00001bfe
  370090:	000012a4 	.word	0x000012a4
  370094:	0000064d 	.word	0x0000064d
  370098:	00000651 	.word	0x00000651
  37009c:	00000669 	.word	0x00000669
  3700a0:	00000681 	.word	0x00000681
  3700a4:	000006c9 	.word	0x000006c9
  3700a8:	00000d6c 	.word	0x00000d6c
  3700ac:	000006b6 	.word	0x000006b6
  3700b0:	000006c5 	.word	0x000006c5
  3700b4:	0000023d 	.word	0x0000023d
