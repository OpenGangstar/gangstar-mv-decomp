/* _ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj
 * RenderFX::SetColorTransform(gameswf::character*, unsigned int, unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60254
 * Address: 0x003b20f5  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60254
 * Status: analysis listing
 */

003b20f4 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj>:
  3b20f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b20f6:	4647      	mov	r7, r8
  3b20f8:	b480      	push	{r7}
  3b20fa:	b088      	sub	sp, #32
  3b20fc:	4688      	mov	r8, r1
  3b20fe:	1c16      	adds	r6, r2, #0
  3b2100:	1c1d      	adds	r5, r3, #0
  3b2102:	2900      	cmp	r1, #0
  3b2104:	d070      	beq.n	3b21e8 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xf4>
  3b2106:	0210      	lsls	r0, r2, #8
  3b2108:	0e00      	lsrs	r0, r0, #24
  3b210a:	f6cc eb8a 	blx	27e820 <_stack+0x1fe820>
  3b210e:	4956      	ldr	r1, [pc, #344]	(3b2268 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x174>)
  3b2110:	f6cc efd0 	blx	27f0b4 <_stack+0x1ff0b4>
  3b2114:	4955      	ldr	r1, [pc, #340]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b2116:	1c04      	adds	r4, r0, #0
  3b2118:	f6cc ec30 	blx	27e97c <_stack+0x1fe97c>
  3b211c:	2800      	cmp	r0, #0
  3b211e:	d000      	beq.n	3b2122 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x2e>
  3b2120:	e099      	b.n	3b2256 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x162>
  3b2122:	2400      	movs	r4, #0
  3b2124:	0430      	lsls	r0, r6, #16
  3b2126:	0e00      	lsrs	r0, r0, #24
  3b2128:	9400      	str	r4, [sp, #0]
  3b212a:	f6cc eb7a 	blx	27e820 <_stack+0x1fe820>
  3b212e:	494e      	ldr	r1, [pc, #312]	(3b2268 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x174>)
  3b2130:	f6cc efc0 	blx	27f0b4 <_stack+0x1ff0b4>
  3b2134:	494d      	ldr	r1, [pc, #308]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b2136:	1c07      	adds	r7, r0, #0
  3b2138:	f6cc ec20 	blx	27e97c <_stack+0x1fe97c>
  3b213c:	2800      	cmp	r0, #0
  3b213e:	d000      	beq.n	3b2142 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x4e>
  3b2140:	e081      	b.n	3b2246 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x152>
  3b2142:	2700      	movs	r7, #0
  3b2144:	466c      	mov	r4, sp
  3b2146:	20ff      	movs	r0, #255
  3b2148:	60a7      	str	r7, [r4, #8]
  3b214a:	4030      	ands	r0, r6
  3b214c:	f6cc eb68 	blx	27e820 <_stack+0x1fe820>
  3b2150:	4945      	ldr	r1, [pc, #276]	(3b2268 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x174>)
  3b2152:	f6cc efb0 	blx	27f0b4 <_stack+0x1ff0b4>
  3b2156:	4945      	ldr	r1, [pc, #276]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b2158:	1c07      	adds	r7, r0, #0
  3b215a:	f6cc ec10 	blx	27e97c <_stack+0x1fe97c>
  3b215e:	2800      	cmp	r0, #0
  3b2160:	d169      	bne.n	3b2236 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x142>
  3b2162:	2700      	movs	r7, #0
  3b2164:	0e30      	lsrs	r0, r6, #24
  3b2166:	6127      	str	r7, [r4, #16]
  3b2168:	f6cc eb5a 	blx	27e820 <_stack+0x1fe820>
  3b216c:	493e      	ldr	r1, [pc, #248]	(3b2268 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x174>)
  3b216e:	f6cc efa2 	blx	27f0b4 <_stack+0x1ff0b4>
  3b2172:	493e      	ldr	r1, [pc, #248]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b2174:	1c06      	adds	r6, r0, #0
  3b2176:	f6cc ec02 	blx	27e97c <_stack+0x1fe97c>
  3b217a:	2800      	cmp	r0, #0
  3b217c:	d154      	bne.n	3b2228 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x134>
  3b217e:	2600      	movs	r6, #0
  3b2180:	0228      	lsls	r0, r5, #8
  3b2182:	61a6      	str	r6, [r4, #24]
  3b2184:	0e00      	lsrs	r0, r0, #24
  3b2186:	f6cc eb4c 	blx	27e820 <_stack+0x1fe820>
  3b218a:	4938      	ldr	r1, [pc, #224]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b218c:	1c06      	adds	r6, r0, #0
  3b218e:	f6cc ebf6 	blx	27e97c <_stack+0x1fe97c>
  3b2192:	2800      	cmp	r0, #0
  3b2194:	d141      	bne.n	3b221a <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x126>
  3b2196:	2600      	movs	r6, #0
  3b2198:	0428      	lsls	r0, r5, #16
  3b219a:	6066      	str	r6, [r4, #4]
  3b219c:	0e00      	lsrs	r0, r0, #24
  3b219e:	f6cc eb40 	blx	27e820 <_stack+0x1fe820>
  3b21a2:	4932      	ldr	r1, [pc, #200]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b21a4:	1c06      	adds	r6, r0, #0
  3b21a6:	f6cc ebea 	blx	27e97c <_stack+0x1fe97c>
  3b21aa:	2800      	cmp	r0, #0
  3b21ac:	d12e      	bne.n	3b220c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x118>
  3b21ae:	2600      	movs	r6, #0
  3b21b0:	20ff      	movs	r0, #255
  3b21b2:	60e6      	str	r6, [r4, #12]
  3b21b4:	4028      	ands	r0, r5
  3b21b6:	f6cc eb34 	blx	27e820 <_stack+0x1fe820>
  3b21ba:	492c      	ldr	r1, [pc, #176]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b21bc:	1c06      	adds	r6, r0, #0
  3b21be:	f6cc ebde 	blx	27e97c <_stack+0x1fe97c>
  3b21c2:	2800      	cmp	r0, #0
  3b21c4:	d11b      	bne.n	3b21fe <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x10a>
  3b21c6:	2600      	movs	r6, #0
  3b21c8:	0e28      	lsrs	r0, r5, #24
  3b21ca:	6166      	str	r6, [r4, #20]
  3b21cc:	f6cc eb28 	blx	27e820 <_stack+0x1fe820>
  3b21d0:	4926      	ldr	r1, [pc, #152]	(3b226c <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x178>)
  3b21d2:	1c05      	adds	r5, r0, #0
  3b21d4:	f6cc ebd2 	blx	27e97c <_stack+0x1fe97c>
  3b21d8:	2800      	cmp	r0, #0
  3b21da:	d109      	bne.n	3b21f0 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xfc>
  3b21dc:	2500      	movs	r5, #0
  3b21de:	61e5      	str	r5, [r4, #28]
  3b21e0:	4640      	mov	r0, r8
  3b21e2:	4669      	mov	r1, sp
  3b21e4:	f7c5 ff00 	bl	377fe8 <_ZN7gameswf9character10set_cxformERKNS_6cxformE>
  3b21e8:	b008      	add	sp, #32
  3b21ea:	bc04      	pop	{r2}
  3b21ec:	4690      	mov	r8, r2
  3b21ee:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b21f0:	1c28      	adds	r0, r5, #0
  3b21f2:	491f      	ldr	r1, [pc, #124]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b21f4:	f6cc edea 	blx	27edcc <_stack+0x1fedcc>
  3b21f8:	2800      	cmp	r0, #0
  3b21fa:	d1f0      	bne.n	3b21de <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xea>
  3b21fc:	e7ee      	b.n	3b21dc <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xe8>
  3b21fe:	1c30      	adds	r0, r6, #0
  3b2200:	491b      	ldr	r1, [pc, #108]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b2202:	f6cc ede4 	blx	27edcc <_stack+0x1fedcc>
  3b2206:	2800      	cmp	r0, #0
  3b2208:	d1de      	bne.n	3b21c8 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xd4>
  3b220a:	e7dc      	b.n	3b21c6 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xd2>
  3b220c:	1c30      	adds	r0, r6, #0
  3b220e:	4918      	ldr	r1, [pc, #96]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b2210:	f6cc eddc 	blx	27edcc <_stack+0x1fedcc>
  3b2214:	2800      	cmp	r0, #0
  3b2216:	d1cb      	bne.n	3b21b0 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xbc>
  3b2218:	e7c9      	b.n	3b21ae <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xba>
  3b221a:	1c30      	adds	r0, r6, #0
  3b221c:	4914      	ldr	r1, [pc, #80]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b221e:	f6cc edd6 	blx	27edcc <_stack+0x1fedcc>
  3b2222:	2800      	cmp	r0, #0
  3b2224:	d1b8      	bne.n	3b2198 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xa4>
  3b2226:	e7b6      	b.n	3b2196 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0xa2>
  3b2228:	1c30      	adds	r0, r6, #0
  3b222a:	4911      	ldr	r1, [pc, #68]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b222c:	f6cc edce 	blx	27edcc <_stack+0x1fedcc>
  3b2230:	2800      	cmp	r0, #0
  3b2232:	d1a5      	bne.n	3b2180 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x8c>
  3b2234:	e7a3      	b.n	3b217e <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x8a>
  3b2236:	1c38      	adds	r0, r7, #0
  3b2238:	490d      	ldr	r1, [pc, #52]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b223a:	f6cc edc8 	blx	27edcc <_stack+0x1fedcc>
  3b223e:	2800      	cmp	r0, #0
  3b2240:	d000      	beq.n	3b2244 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x150>
  3b2242:	e78f      	b.n	3b2164 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x70>
  3b2244:	e78d      	b.n	3b2162 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x6e>
  3b2246:	1c38      	adds	r0, r7, #0
  3b2248:	4909      	ldr	r1, [pc, #36]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b224a:	f6cc edc0 	blx	27edcc <_stack+0x1fedcc>
  3b224e:	2800      	cmp	r0, #0
  3b2250:	d000      	beq.n	3b2254 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x160>
  3b2252:	e777      	b.n	3b2144 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x50>
  3b2254:	e775      	b.n	3b2142 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x4e>
  3b2256:	1c20      	adds	r0, r4, #0
  3b2258:	4905      	ldr	r1, [pc, #20]	(3b2270 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x17c>)
  3b225a:	f6cc edb8 	blx	27edcc <_stack+0x1fedcc>
  3b225e:	2800      	cmp	r0, #0
  3b2260:	d000      	beq.n	3b2264 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x170>
  3b2262:	e75f      	b.n	3b2124 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x30>
  3b2264:	e75d      	b.n	3b2122 <_ZN8RenderFX17SetColorTransformEPN7gameswf9characterEjj+0x2e>
  3b2266:	46c0      	nop			(mov r8, r8)
  3b2268:	437f0000 	.word	0x437f0000
  3b226c:	ff7fffff 	.word	0xff7fffff
  3b2270:	7f7fffff 	.word	0x7f7fffff
