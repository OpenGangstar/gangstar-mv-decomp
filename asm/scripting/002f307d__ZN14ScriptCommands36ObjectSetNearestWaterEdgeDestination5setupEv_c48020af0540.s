/* _ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv
 * ScriptCommands::ObjectSetNearestWaterEdgeDestination::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59119
 * Address: 0x002f307d  Size: 0x190
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59119
 * Status: analysis listing
 */

002f307c <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv>:
  2f307c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f307e:	465f      	mov	r7, fp
  2f3080:	4656      	mov	r6, sl
  2f3082:	464d      	mov	r5, r9
  2f3084:	4644      	mov	r4, r8
  2f3086:	b4f0      	push	{r4, r5, r6, r7}
  2f3088:	1c03      	adds	r3, r0, #0
  2f308a:	6959      	ldr	r1, [r3, #20]
  2f308c:	b099      	sub	sp, #100
  2f308e:	6840      	ldr	r0, [r0, #4]
  2f3090:	f7f4 fef2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3094:	4d54      	ldr	r5, [pc, #336]	(2f31e8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x16c>)
  2f3096:	4b55      	ldr	r3, [pc, #340]	(2f31ec <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x170>)
  2f3098:	1c04      	adds	r4, r0, #0
  2f309a:	447d      	add	r5, pc
  2f309c:	58ea      	ldr	r2, [r5, r3]
  2f309e:	2324      	movs	r3, #36
  2f30a0:	5cc3      	ldrb	r3, [r0, r3]
  2f30a2:	56d3      	ldrsb	r3, [r2, r3]
  2f30a4:	2b08      	cmp	r3, #8
  2f30a6:	d006      	beq.n	2f30b6 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x3a>
  2f30a8:	b019      	add	sp, #100
  2f30aa:	bc3c      	pop	{r2, r3, r4, r5}
  2f30ac:	4690      	mov	r8, r2
  2f30ae:	4699      	mov	r9, r3
  2f30b0:	46a2      	mov	sl, r4
  2f30b2:	46ab      	mov	fp, r5
  2f30b4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f30b6:	4f4e      	ldr	r7, [pc, #312]	(2f31f0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x174>)
  2f30b8:	19ee      	adds	r6, r5, r7
  2f30ba:	6a73      	ldr	r3, [r6, #36]
  2f30bc:	07da      	lsls	r2, r3, #31
  2f30be:	d573      	bpl.n	2f31a8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x12c>
  2f30c0:	aa14      	add	r2, sp, #80
  2f30c2:	2300      	movs	r3, #0
  2f30c4:	4690      	mov	r8, r2
  2f30c6:	6053      	str	r3, [r2, #4]
  2f30c8:	6093      	str	r3, [r2, #8]
  2f30ca:	4a4a      	ldr	r2, [pc, #296]	(2f31f4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x178>)
  2f30cc:	19ed      	adds	r5, r5, r7
  2f30ce:	1c2e      	adds	r6, r5, #0
  2f30d0:	9206      	str	r2, [sp, #24]
  2f30d2:	466a      	mov	r2, sp
  2f30d4:	3244      	adds	r2, #68
  2f30d6:	353c      	adds	r5, #60
  2f30d8:	9207      	str	r2, [sp, #28]
  2f30da:	321a      	adds	r2, #26
  2f30dc:	9508      	str	r5, [sp, #32]
  2f30de:	9314      	str	r3, [sp, #80]
  2f30e0:	3628      	adds	r6, #40
  2f30e2:	ad0e      	add	r5, sp, #56
  2f30e4:	9209      	str	r2, [sp, #36]
  2f30e6:	af0b      	add	r7, sp, #44
  2f30e8:	8833      	ldrh	r3, [r6, #0]
  2f30ea:	9807      	ldr	r0, [sp, #28]
  2f30ec:	1c21      	adds	r1, r4, #0
  2f30ee:	469a      	mov	sl, r3
  2f30f0:	6823      	ldr	r3, [r4, #0]
  2f30f2:	6ddb      	ldr	r3, [r3, #92]
  2f30f4:	4798      	blx	r3
  2f30f6:	2200      	movs	r2, #0
  2f30f8:	4651      	mov	r1, sl
  2f30fa:	9200      	str	r2, [sp, #0]
  2f30fc:	9201      	str	r2, [sp, #4]
  2f30fe:	1c28      	adds	r0, r5, #0
  2f3100:	9a09      	ldr	r2, [sp, #36]
  2f3102:	9b07      	ldr	r3, [sp, #28]
  2f3104:	f7bc fb9e 	bl	2af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>
  2f3108:	682b      	ldr	r3, [r5, #0]
  2f310a:	1c38      	adds	r0, r7, #0
  2f310c:	1c21      	adds	r1, r4, #0
  2f310e:	9303      	str	r3, [sp, #12]
  2f3110:	686a      	ldr	r2, [r5, #4]
  2f3112:	9204      	str	r2, [sp, #16]
  2f3114:	68ab      	ldr	r3, [r5, #8]
  2f3116:	9305      	str	r3, [sp, #20]
  2f3118:	6823      	ldr	r3, [r4, #0]
  2f311a:	6ddb      	ldr	r3, [r3, #92]
  2f311c:	4798      	blx	r3
  2f311e:	6839      	ldr	r1, [r7, #0]
  2f3120:	9803      	ldr	r0, [sp, #12]
  2f3122:	f78b ebc0 	blx	27e8a4 <_stack+0x1fe8a4>
  2f3126:	6879      	ldr	r1, [r7, #4]
  2f3128:	4682      	mov	sl, r0
  2f312a:	9804      	ldr	r0, [sp, #16]
  2f312c:	f78b ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2f3130:	68b9      	ldr	r1, [r7, #8]
  2f3132:	4681      	mov	r9, r0
  2f3134:	9805      	ldr	r0, [sp, #20]
  2f3136:	f78b ebb6 	blx	27e8a4 <_stack+0x1fe8a4>
  2f313a:	4651      	mov	r1, sl
  2f313c:	4683      	mov	fp, r0
  2f313e:	4650      	mov	r0, sl
  2f3140:	f78c e824 	blx	27f18c <_stack+0x1ff18c>
  2f3144:	4649      	mov	r1, r9
  2f3146:	4682      	mov	sl, r0
  2f3148:	4648      	mov	r0, r9
  2f314a:	f78c e820 	blx	27f18c <_stack+0x1ff18c>
  2f314e:	1c01      	adds	r1, r0, #0
  2f3150:	4650      	mov	r0, sl
  2f3152:	f78b ef44 	blx	27efdc <_stack+0x1fefdc>
  2f3156:	4659      	mov	r1, fp
  2f3158:	4682      	mov	sl, r0
  2f315a:	4658      	mov	r0, fp
  2f315c:	f78c e816 	blx	27f18c <_stack+0x1ff18c>
  2f3160:	1c01      	adds	r1, r0, #0
  2f3162:	4650      	mov	r0, sl
  2f3164:	f78b ef3a 	blx	27efdc <_stack+0x1fefdc>
  2f3168:	4922      	ldr	r1, [pc, #136]	(2f31f4 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x178>)
  2f316a:	4682      	mov	sl, r0
  2f316c:	9806      	ldr	r0, [sp, #24]
  2f316e:	f78b ea08 	blx	27e580 <_stack+0x1fe580>
  2f3172:	2800      	cmp	r0, #0
  2f3174:	d105      	bne.n	2f3182 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x106>
  2f3176:	9806      	ldr	r0, [sp, #24]
  2f3178:	4651      	mov	r1, sl
  2f317a:	f78b eb5e 	blx	27e838 <_stack+0x1fe838>
  2f317e:	2800      	cmp	r0, #0
  2f3180:	d008      	beq.n	2f3194 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x118>
  2f3182:	9b03      	ldr	r3, [sp, #12]
  2f3184:	4642      	mov	r2, r8
  2f3186:	6013      	str	r3, [r2, #0]
  2f3188:	9b04      	ldr	r3, [sp, #16]
  2f318a:	6053      	str	r3, [r2, #4]
  2f318c:	9b05      	ldr	r3, [sp, #20]
  2f318e:	6093      	str	r3, [r2, #8]
  2f3190:	4653      	mov	r3, sl
  2f3192:	9306      	str	r3, [sp, #24]
  2f3194:	9a08      	ldr	r2, [sp, #32]
  2f3196:	3604      	adds	r6, #4
  2f3198:	4296      	cmp	r6, r2
  2f319a:	d1a5      	bne.n	2f30e8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x6c>
  2f319c:	1c20      	adds	r0, r4, #0
  2f319e:	4641      	mov	r1, r8
  2f31a0:	2264      	movs	r2, #100
  2f31a2:	f019 fa65 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2f31a6:	e77f      	b.n	2f30a8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x2c>
  2f31a8:	2324      	movs	r3, #36
  2f31aa:	199b      	adds	r3, r3, r6
  2f31ac:	1c18      	adds	r0, r3, #0
  2f31ae:	4698      	mov	r8, r3
  2f31b0:	f78b ed2e 	blx	27ec10 <_stack+0x1fec10>
  2f31b4:	2800      	cmp	r0, #0
  2f31b6:	d083      	beq.n	2f30c0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x44>
  2f31b8:	4b0f      	ldr	r3, [pc, #60]	(2f31f8 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x17c>)
  2f31ba:	4640      	mov	r0, r8
  2f31bc:	58eb      	ldr	r3, [r5, r3]
  2f31be:	681b      	ldr	r3, [r3, #0]
  2f31c0:	62b3      	str	r3, [r6, #40]
  2f31c2:	4b0e      	ldr	r3, [pc, #56]	(2f31fc <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x180>)
  2f31c4:	58eb      	ldr	r3, [r5, r3]
  2f31c6:	681b      	ldr	r3, [r3, #0]
  2f31c8:	62f3      	str	r3, [r6, #44]
  2f31ca:	4b0d      	ldr	r3, [pc, #52]	(2f3200 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x184>)
  2f31cc:	58eb      	ldr	r3, [r5, r3]
  2f31ce:	681b      	ldr	r3, [r3, #0]
  2f31d0:	6333      	str	r3, [r6, #48]
  2f31d2:	4b0c      	ldr	r3, [pc, #48]	(2f3204 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x188>)
  2f31d4:	58eb      	ldr	r3, [r5, r3]
  2f31d6:	681b      	ldr	r3, [r3, #0]
  2f31d8:	6373      	str	r3, [r6, #52]
  2f31da:	4b0b      	ldr	r3, [pc, #44]	(2f3208 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x18c>)
  2f31dc:	58eb      	ldr	r3, [r5, r3]
  2f31de:	681b      	ldr	r3, [r3, #0]
  2f31e0:	63b3      	str	r3, [r6, #56]
  2f31e2:	f78b ee36 	blx	27ee50 <_stack+0x1fee50>
  2f31e6:	e76b      	b.n	2f30c0 <_ZN14ScriptCommands36ObjectSetNearestWaterEdgeDestination5setupEv+0x44>
  2f31e8:	00380aea 	.word	0x00380aea
  2f31ec:	000005a4 	.word	0x000005a4
  2f31f0:	00431e90 	.word	0x00431e90
  2f31f4:	bf800000 	.word	0xbf800000
  2f31f8:	00000f24 	.word	0x00000f24
  2f31fc:	00001b2c 	.word	0x00001b2c
  2f3200:	00000e70 	.word	0x00000e70
  2f3204:	000033f0 	.word	0x000033f0
  2f3208:	00001b10 	.word	0x00001b10
