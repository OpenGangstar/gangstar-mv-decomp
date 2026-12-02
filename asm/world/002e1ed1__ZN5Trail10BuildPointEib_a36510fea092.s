/* _ZN5Trail10BuildPointEib
 * Trail::BuildPoint(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51548
 * Address: 0x002e1ed1  Size: 0x308
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51548
 * Status: analysis listing
 */

002e1ed0 <_ZN5Trail10BuildPointEib>:
  2e1ed0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e1ed2:	465f      	mov	r7, fp
  2e1ed4:	4656      	mov	r6, sl
  2e1ed6:	464d      	mov	r5, r9
  2e1ed8:	4644      	mov	r4, r8
  2e1eda:	b4f0      	push	{r4, r5, r6, r7}
  2e1edc:	4bbb      	ldr	r3, [pc, #748]	(2e21cc <_ZN5Trail10BuildPointEib+0x2fc>)
  2e1ede:	b093      	sub	sp, #76
  2e1ee0:	ae0d      	add	r6, sp, #52
  2e1ee2:	447b      	add	r3, pc
  2e1ee4:	9303      	str	r3, [sp, #12]
  2e1ee6:	2300      	movs	r3, #0
  2e1ee8:	1c04      	adds	r4, r0, #0
  2e1eea:	1c0f      	adds	r7, r1, #0
  2e1eec:	9209      	str	r2, [sp, #36]
  2e1eee:	930d      	str	r3, [sp, #52]
  2e1ef0:	6073      	str	r3, [r6, #4]
  2e1ef2:	60b3      	str	r3, [r6, #8]
  2e1ef4:	2900      	cmp	r1, #0
  2e1ef6:	d000      	beq.n	2e1efa <_ZN5Trail10BuildPointEib+0x2a>
  2e1ef8:	e12f      	b.n	2e215a <_ZN5Trail10BuildPointEib+0x28a>
  2e1efa:	6a45      	ldr	r5, [r0, #36]
  2e1efc:	221c      	movs	r2, #28
  2e1efe:	1952      	adds	r2, r2, r5
  2e1f00:	6851      	ldr	r1, [r2, #4]
  2e1f02:	6868      	ldr	r0, [r5, #4]
  2e1f04:	4690      	mov	r8, r2
  2e1f06:	f79c ecce 	blx	27e8a4 <_stack+0x1fe8a4>
  2e1f0a:	4643      	mov	r3, r8
  2e1f0c:	6899      	ldr	r1, [r3, #8]
  2e1f0e:	4682      	mov	sl, r0
  2e1f10:	68a8      	ldr	r0, [r5, #8]
  2e1f12:	f79c ecc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2e1f16:	69e9      	ldr	r1, [r5, #28]
  2e1f18:	4680      	mov	r8, r0
  2e1f1a:	6828      	ldr	r0, [r5, #0]
  2e1f1c:	f79c ecc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2e1f20:	4652      	mov	r2, sl
  2e1f22:	6072      	str	r2, [r6, #4]
  2e1f24:	4643      	mov	r3, r8
  2e1f26:	2200      	movs	r2, #0
  2e1f28:	900d      	str	r0, [sp, #52]
  2e1f2a:	60b3      	str	r3, [r6, #8]
  2e1f2c:	4692      	mov	sl, r2
  2e1f2e:	9205      	str	r2, [sp, #20]
  2e1f30:	1c30      	adds	r0, r6, #0
  2e1f32:	f7ad ffa1 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2e1f36:	ad0a      	add	r5, sp, #40
  2e1f38:	2200      	movs	r2, #0
  2e1f3a:	606a      	str	r2, [r5, #4]
  2e1f3c:	60aa      	str	r2, [r5, #8]
  2e1f3e:	6a63      	ldr	r3, [r4, #36]
  2e1f40:	920a      	str	r2, [sp, #40]
  2e1f42:	4690      	mov	r8, r2
  2e1f44:	6872      	ldr	r2, [r6, #4]
  2e1f46:	4453      	add	r3, sl
  2e1f48:	68b6      	ldr	r6, [r6, #8]
  2e1f4a:	9200      	str	r2, [sp, #0]
  2e1f4c:	695a      	ldr	r2, [r3, #20]
  2e1f4e:	9201      	str	r2, [sp, #4]
  2e1f50:	691a      	ldr	r2, [r3, #16]
  2e1f52:	68db      	ldr	r3, [r3, #12]
  2e1f54:	9901      	ldr	r1, [sp, #4]
  2e1f56:	4691      	mov	r9, r2
  2e1f58:	469b      	mov	fp, r3
  2e1f5a:	9b00      	ldr	r3, [sp, #0]
  2e1f5c:	2280      	movs	r2, #128
  2e1f5e:	0612      	lsls	r2, r2, #24
  2e1f60:	1898      	adds	r0, r3, r2
  2e1f62:	f79d e914 	blx	27f18c <_stack+0x1ff18c>
  2e1f66:	4649      	mov	r1, r9
  2e1f68:	9004      	str	r0, [sp, #16]
  2e1f6a:	1c30      	adds	r0, r6, #0
  2e1f6c:	f79d e90e 	blx	27f18c <_stack+0x1ff18c>
  2e1f70:	1c01      	adds	r1, r0, #0
  2e1f72:	9804      	ldr	r0, [sp, #16]
  2e1f74:	f79d e832 	blx	27efdc <_stack+0x1fefdc>
  2e1f78:	2380      	movs	r3, #128
  2e1f7a:	061b      	lsls	r3, r3, #24
  2e1f7c:	4659      	mov	r1, fp
  2e1f7e:	900a      	str	r0, [sp, #40]
  2e1f80:	18f0      	adds	r0, r6, r3
  2e1f82:	f79d e904 	blx	27f18c <_stack+0x1ff18c>
  2e1f86:	990d      	ldr	r1, [sp, #52]
  2e1f88:	1c06      	adds	r6, r0, #0
  2e1f8a:	9801      	ldr	r0, [sp, #4]
  2e1f8c:	f79d e8fe 	blx	27f18c <_stack+0x1ff18c>
  2e1f90:	1c01      	adds	r1, r0, #0
  2e1f92:	1c30      	adds	r0, r6, #0
  2e1f94:	f79d e822 	blx	27efdc <_stack+0x1fefdc>
  2e1f98:	9a0d      	ldr	r2, [sp, #52]
  2e1f9a:	2380      	movs	r3, #128
  2e1f9c:	061b      	lsls	r3, r3, #24
  2e1f9e:	18d1      	adds	r1, r2, r3
  2e1fa0:	6068      	str	r0, [r5, #4]
  2e1fa2:	4648      	mov	r0, r9
  2e1fa4:	f79d e8f2 	blx	27f18c <_stack+0x1ff18c>
  2e1fa8:	4659      	mov	r1, fp
  2e1faa:	1c06      	adds	r6, r0, #0
  2e1fac:	9800      	ldr	r0, [sp, #0]
  2e1fae:	f79d e8ee 	blx	27f18c <_stack+0x1ff18c>
  2e1fb2:	1c01      	adds	r1, r0, #0
  2e1fb4:	1c30      	adds	r0, r6, #0
  2e1fb6:	f79d e812 	blx	27efdc <_stack+0x1fefdc>
  2e1fba:	60a8      	str	r0, [r5, #8]
  2e1fbc:	1c28      	adds	r0, r5, #0
  2e1fbe:	f7ad ff5b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2e1fc2:	6a62      	ldr	r2, [r4, #36]
  2e1fc4:	21fc      	movs	r1, #252
  2e1fc6:	0589      	lsls	r1, r1, #22
  2e1fc8:	68a0      	ldr	r0, [r4, #8]
  2e1fca:	4492      	add	sl, r2
  2e1fcc:	9202      	str	r2, [sp, #8]
  2e1fce:	f79d e8de 	blx	27f18c <_stack+0x1ff18c>
  2e1fd2:	990a      	ldr	r1, [sp, #40]
  2e1fd4:	1c06      	adds	r6, r0, #0
  2e1fd6:	f79d e8da 	blx	27f18c <_stack+0x1ff18c>
  2e1fda:	6869      	ldr	r1, [r5, #4]
  2e1fdc:	9000      	str	r0, [sp, #0]
  2e1fde:	1c30      	adds	r0, r6, #0
  2e1fe0:	f79d e8d4 	blx	27f18c <_stack+0x1ff18c>
  2e1fe4:	68a9      	ldr	r1, [r5, #8]
  2e1fe6:	9001      	str	r0, [sp, #4]
  2e1fe8:	1c30      	adds	r0, r6, #0
  2e1fea:	f79d e8d0 	blx	27f18c <_stack+0x1ff18c>
  2e1fee:	4653      	mov	r3, sl
  2e1ff0:	681e      	ldr	r6, [r3, #0]
  2e1ff2:	4683      	mov	fp, r0
  2e1ff4:	9900      	ldr	r1, [sp, #0]
  2e1ff6:	1c30      	adds	r0, r6, #0
  2e1ff8:	f79c ec54 	blx	27e8a4 <_stack+0x1fe8a4>
  2e1ffc:	4652      	mov	r2, sl
  2e1ffe:	9006      	str	r0, [sp, #24]
  2e2000:	6852      	ldr	r2, [r2, #4]
  2e2002:	9901      	ldr	r1, [sp, #4]
  2e2004:	1c10      	adds	r0, r2, #0
  2e2006:	4691      	mov	r9, r2
  2e2008:	f79c ec4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2e200c:	4653      	mov	r3, sl
  2e200e:	9007      	str	r0, [sp, #28]
  2e2010:	689d      	ldr	r5, [r3, #8]
  2e2012:	4659      	mov	r1, fp
  2e2014:	46c2      	mov	sl, r8
  2e2016:	1c28      	adds	r0, r5, #0
  2e2018:	f79c ec44 	blx	27e8a4 <_stack+0x1fe8a4>
  2e201c:	1c31      	adds	r1, r6, #0
  2e201e:	9008      	str	r0, [sp, #32]
  2e2020:	9800      	ldr	r0, [sp, #0]
  2e2022:	f79c efdc 	blx	27efdc <_stack+0x1fefdc>
  2e2026:	4649      	mov	r1, r9
  2e2028:	9000      	str	r0, [sp, #0]
  2e202a:	9801      	ldr	r0, [sp, #4]
  2e202c:	f79c efd6 	blx	27efdc <_stack+0x1fefdc>
  2e2030:	1c29      	adds	r1, r5, #0
  2e2032:	9001      	str	r0, [sp, #4]
  2e2034:	4658      	mov	r0, fp
  2e2036:	f79c efd2 	blx	27efdc <_stack+0x1fefdc>
  2e203a:	6ae3      	ldr	r3, [r4, #44]
  2e203c:	9004      	str	r0, [sp, #16]
  2e203e:	42bb      	cmp	r3, r7
  2e2040:	d03b      	beq.n	2e20ba <_ZN5Trail10BuildPointEib+0x1ea>
  2e2042:	9b05      	ldr	r3, [sp, #20]
  2e2044:	1c30      	adds	r0, r6, #0
  2e2046:	3301      	adds	r3, #1
  2e2048:	00da      	lsls	r2, r3, #3
  2e204a:	1ad3      	subs	r3, r2, r3
  2e204c:	9a02      	ldr	r2, [sp, #8]
  2e204e:	009b      	lsls	r3, r3, #2
  2e2050:	18d2      	adds	r2, r2, r3
  2e2052:	6811      	ldr	r1, [r2, #0]
  2e2054:	4692      	mov	sl, r2
  2e2056:	f79c ec26 	blx	27e8a4 <_stack+0x1fe8a4>
  2e205a:	4653      	mov	r3, sl
  2e205c:	6859      	ldr	r1, [r3, #4]
  2e205e:	4683      	mov	fp, r0
  2e2060:	4648      	mov	r0, r9
  2e2062:	f79c ec20 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2066:	4652      	mov	r2, sl
  2e2068:	6891      	ldr	r1, [r2, #8]
  2e206a:	1c06      	adds	r6, r0, #0
  2e206c:	1c28      	adds	r0, r5, #0
  2e206e:	f79c ec1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2072:	4659      	mov	r1, fp
  2e2074:	1c05      	adds	r5, r0, #0
  2e2076:	4658      	mov	r0, fp
  2e2078:	f79d e888 	blx	27f18c <_stack+0x1ff18c>
  2e207c:	1c31      	adds	r1, r6, #0
  2e207e:	4682      	mov	sl, r0
  2e2080:	1c30      	adds	r0, r6, #0
  2e2082:	f79d e884 	blx	27f18c <_stack+0x1ff18c>
  2e2086:	1c01      	adds	r1, r0, #0
  2e2088:	4650      	mov	r0, sl
  2e208a:	f79c efa8 	blx	27efdc <_stack+0x1fefdc>
  2e208e:	1c29      	adds	r1, r5, #0
  2e2090:	1c06      	adds	r6, r0, #0
  2e2092:	1c28      	adds	r0, r5, #0
  2e2094:	f79d e87a 	blx	27f18c <_stack+0x1ff18c>
  2e2098:	1c01      	adds	r1, r0, #0
  2e209a:	1c30      	adds	r0, r6, #0
  2e209c:	f79c ef9e 	blx	27efdc <_stack+0x1fefdc>
  2e20a0:	f79c ee1c 	blx	27ecdc <_stack+0x1fecdc>
  2e20a4:	f79c eb44 	blx	27e730 <_stack+0x1fe730>
  2e20a8:	f79c ed7c 	blx	27eba4 <_stack+0x1feba4>
  2e20ac:	4948      	ldr	r1, [pc, #288]	(2e21d0 <_ZN5Trail10BuildPointEib+0x300>)
  2e20ae:	f79d e802 	blx	27f0b4 <_stack+0x1ff0b4>
  2e20b2:	4641      	mov	r1, r8
  2e20b4:	f79c ef92 	blx	27efdc <_stack+0x1fefdc>
  2e20b8:	4682      	mov	sl, r0
  2e20ba:	6ce0      	ldr	r0, [r4, #76]
  2e20bc:	9010      	str	r0, [sp, #64]
  2e20be:	2800      	cmp	r0, #0
  2e20c0:	d003      	beq.n	2e20ca <_ZN5Trail10BuildPointEib+0x1fa>
  2e20c2:	6843      	ldr	r3, [r0, #4]
  2e20c4:	3301      	adds	r3, #1
  2e20c6:	6043      	str	r3, [r0, #4]
  2e20c8:	6ce0      	ldr	r0, [r4, #76]
  2e20ca:	2105      	movs	r1, #5
  2e20cc:	f149 fa30 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2e20d0:	ab10      	add	r3, sp, #64
  2e20d2:	1c05      	adds	r5, r0, #0
  2e20d4:	4698      	mov	r8, r3
  2e20d6:	6058      	str	r0, [r3, #4]
  2e20d8:	2f00      	cmp	r7, #0
  2e20da:	d062      	beq.n	2e21a2 <_ZN5Trail10BuildPointEib+0x2d2>
  2e20dc:	2700      	movs	r7, #0
  2e20de:	46b9      	mov	r9, r7
  2e20e0:	9a05      	ldr	r2, [sp, #20]
  2e20e2:	00d3      	lsls	r3, r2, #3
  2e20e4:	189b      	adds	r3, r3, r2
  2e20e6:	9a06      	ldr	r2, [sp, #24]
  2e20e8:	00db      	lsls	r3, r3, #3
  2e20ea:	18ee      	adds	r6, r5, r3
  2e20ec:	6032      	str	r2, [r6, #0]
  2e20ee:	9a07      	ldr	r2, [sp, #28]
  2e20f0:	3324      	adds	r3, #36
  2e20f2:	18ed      	adds	r5, r5, r3
  2e20f4:	6072      	str	r2, [r6, #4]
  2e20f6:	9a08      	ldr	r2, [sp, #32]
  2e20f8:	60b2      	str	r2, [r6, #8]
  2e20fa:	6c22      	ldr	r2, [r4, #64]
  2e20fc:	61b2      	str	r2, [r6, #24]
  2e20fe:	9b00      	ldr	r3, [sp, #0]
  2e2100:	602b      	str	r3, [r5, #0]
  2e2102:	9a01      	ldr	r2, [sp, #4]
  2e2104:	606a      	str	r2, [r5, #4]
  2e2106:	9b04      	ldr	r3, [sp, #16]
  2e2108:	60ab      	str	r3, [r5, #8]
  2e210a:	6c23      	ldr	r3, [r4, #64]
  2e210c:	61ab      	str	r3, [r5, #24]
  2e210e:	9a09      	ldr	r2, [sp, #36]
  2e2110:	2a00      	cmp	r2, #0
  2e2112:	d152      	bne.n	2e21ba <_ZN5Trail10BuildPointEib+0x2ea>
  2e2114:	464b      	mov	r3, r9
  2e2116:	61f3      	str	r3, [r6, #28]
  2e2118:	9a03      	ldr	r2, [sp, #12]
  2e211a:	4b2e      	ldr	r3, [pc, #184]	(2e21d4 <_ZN5Trail10BuildPointEib+0x304>)
  2e211c:	20fe      	movs	r0, #254
  2e211e:	0580      	lsls	r0, r0, #22
  2e2120:	18d2      	adds	r2, r2, r3
  2e2122:	68e3      	ldr	r3, [r4, #12]
  2e2124:	4692      	mov	sl, r2
  2e2126:	00db      	lsls	r3, r3, #3
  2e2128:	3304      	adds	r3, #4
  2e212a:	5899      	ldr	r1, [r3, r2]
  2e212c:	f79c ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2130:	61ef      	str	r7, [r5, #28]
  2e2132:	6230      	str	r0, [r6, #32]
  2e2134:	68e3      	ldr	r3, [r4, #12]
  2e2136:	4652      	mov	r2, sl
  2e2138:	20fe      	movs	r0, #254
  2e213a:	00db      	lsls	r3, r3, #3
  2e213c:	0580      	lsls	r0, r0, #22
  2e213e:	5899      	ldr	r1, [r3, r2]
  2e2140:	f79c ebb0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2144:	6228      	str	r0, [r5, #32]
  2e2146:	4640      	mov	r0, r8
  2e2148:	f7ff fea0 	bl	2e1e8c <_ZN6glitch5video15SMapBufferWriteD1Ev>
  2e214c:	b013      	add	sp, #76
  2e214e:	bc3c      	pop	{r2, r3, r4, r5}
  2e2150:	4690      	mov	r8, r2
  2e2152:	4699      	mov	r9, r3
  2e2154:	46a2      	mov	sl, r4
  2e2156:	46ab      	mov	fp, r5
  2e2158:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e215a:	1e4a      	subs	r2, r1, #1
  2e215c:	00d5      	lsls	r5, r2, #3
  2e215e:	6a43      	ldr	r3, [r0, #36]
  2e2160:	1aad      	subs	r5, r5, r2
  2e2162:	00ca      	lsls	r2, r1, #3
  2e2164:	1a52      	subs	r2, r2, r1
  2e2166:	0092      	lsls	r2, r2, #2
  2e2168:	4692      	mov	sl, r2
  2e216a:	4698      	mov	r8, r3
  2e216c:	44d0      	add	r8, sl
  2e216e:	00ad      	lsls	r5, r5, #2
  2e2170:	195d      	adds	r5, r3, r5
  2e2172:	9105      	str	r1, [sp, #20]
  2e2174:	4643      	mov	r3, r8
  2e2176:	6859      	ldr	r1, [r3, #4]
  2e2178:	6868      	ldr	r0, [r5, #4]
  2e217a:	f79c eb94 	blx	27e8a4 <_stack+0x1fe8a4>
  2e217e:	4642      	mov	r2, r8
  2e2180:	6891      	ldr	r1, [r2, #8]
  2e2182:	4681      	mov	r9, r0
  2e2184:	68a8      	ldr	r0, [r5, #8]
  2e2186:	f79c eb8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2e218a:	4643      	mov	r3, r8
  2e218c:	6819      	ldr	r1, [r3, #0]
  2e218e:	4683      	mov	fp, r0
  2e2190:	6828      	ldr	r0, [r5, #0]
  2e2192:	f79c eb88 	blx	27e8a4 <_stack+0x1fe8a4>
  2e2196:	464a      	mov	r2, r9
  2e2198:	465b      	mov	r3, fp
  2e219a:	900d      	str	r0, [sp, #52]
  2e219c:	6072      	str	r2, [r6, #4]
  2e219e:	60b3      	str	r3, [r6, #8]
  2e21a0:	e6c6      	b.n	2e1f30 <_ZN5Trail10BuildPointEib+0x60>
  2e21a2:	6e69      	ldr	r1, [r5, #100]
  2e21a4:	4650      	mov	r0, sl
  2e21a6:	f79c ef1a 	blx	27efdc <_stack+0x1fefdc>
  2e21aa:	2388      	movs	r3, #136
  2e21ac:	4681      	mov	r9, r0
  2e21ae:	58e9      	ldr	r1, [r5, r3]
  2e21b0:	4650      	mov	r0, sl
  2e21b2:	f79c ef14 	blx	27efdc <_stack+0x1fefdc>
  2e21b6:	1c07      	adds	r7, r0, #0
  2e21b8:	e792      	b.n	2e20e0 <_ZN5Trail10BuildPointEib+0x210>
  2e21ba:	2300      	movs	r3, #0
  2e21bc:	61f3      	str	r3, [r6, #28]
  2e21be:	6233      	str	r3, [r6, #32]
  2e21c0:	61eb      	str	r3, [r5, #28]
  2e21c2:	622b      	str	r3, [r5, #32]
  2e21c4:	2300      	movs	r3, #0
  2e21c6:	76eb      	strb	r3, [r5, #27]
  2e21c8:	76f3      	strb	r3, [r6, #27]
  2e21ca:	e7bc      	b.n	2e2146 <_ZN5Trail10BuildPointEib+0x276>
  2e21cc:	00391ca2 	.word	0x00391ca2
  2e21d0:	447a0000 	.word	0x447a0000
  2e21d4:	fff47b68 	.word	0xfff47b68
