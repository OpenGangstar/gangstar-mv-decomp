/* _ZN21CustomSkyBoxSceneNode6setTexEPKc
 * CustomSkyBoxSceneNode::setTex(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69454
 * Address: 0x002dd155  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69454
 * Status: analysis listing
 */

002dd154 <_ZN21CustomSkyBoxSceneNode6setTexEPKc>:
  2dd154:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dd156:	4647      	mov	r7, r8
  2dd158:	b480      	push	{r7}
  2dd15a:	4e54      	ldr	r6, [pc, #336]	(2dd2ac <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x158>)
  2dd15c:	b086      	sub	sp, #24
  2dd15e:	1c04      	adds	r4, r0, #0
  2dd160:	5983      	ldr	r3, [r0, r6]
  2dd162:	1c0d      	adds	r5, r1, #0
  2dd164:	2b00      	cmp	r3, #0
  2dd166:	d006      	beq.n	2dd176 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x22>
  2dd168:	4b51      	ldr	r3, [pc, #324]	(2dd2b0 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x15c>)
  2dd16a:	18c7      	adds	r7, r0, r3
  2dd16c:	1c38      	adds	r0, r7, #0
  2dd16e:	f7a6 fd95 	bl	283c9c <_ZSteqIcSt11char_traitsIcESaIcEEbRKSbIT_T0_T1_EPKS3_>
  2dd172:	2800      	cmp	r0, #0
  2dd174:	d003      	beq.n	2dd17e <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x2a>
  2dd176:	b006      	add	sp, #24
  2dd178:	bc04      	pop	{r2}
  2dd17a:	4690      	mov	r8, r2
  2dd17c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dd17e:	1c28      	adds	r0, r5, #0
  2dd180:	f7a1 e986 	blx	27e490 <_stack+0x1fe490>
  2dd184:	1c29      	adds	r1, r5, #0
  2dd186:	182a      	adds	r2, r5, r0
  2dd188:	1c38      	adds	r0, r7, #0
  2dd18a:	f7ad fc7f 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  2dd18e:	f7a5 f93b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2dd192:	ab05      	add	r3, sp, #20
  2dd194:	4698      	mov	r8, r3
  2dd196:	4b47      	ldr	r3, [pc, #284]	(2dd2b4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x160>)
  2dd198:	58c3      	ldr	r3, [r0, r3]
  2dd19a:	4640      	mov	r0, r8
  2dd19c:	691a      	ldr	r2, [r3, #16]
  2dd19e:	23e0      	movs	r3, #224
  2dd1a0:	58d1      	ldr	r1, [r2, r3]
  2dd1a2:	1c2a      	adds	r2, r5, #0
  2dd1a4:	2300      	movs	r3, #0
  2dd1a6:	f16b fd19 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  2dd1aa:	59a1      	ldr	r1, [r4, r6]
  2dd1ac:	2384      	movs	r3, #132
  2dd1ae:	ae04      	add	r6, sp, #16
  2dd1b0:	680a      	ldr	r2, [r1, #0]
  2dd1b2:	1c30      	adds	r0, r6, #0
  2dd1b4:	58d3      	ldr	r3, [r2, r3]
  2dd1b6:	2200      	movs	r2, #0
  2dd1b8:	4798      	blx	r3
  2dd1ba:	9b04      	ldr	r3, [sp, #16]
  2dd1bc:	2200      	movs	r2, #0
  2dd1be:	9300      	str	r3, [sp, #0]
  2dd1c0:	2b00      	cmp	r3, #0
  2dd1c2:	d003      	beq.n	2dd1cc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x78>
  2dd1c4:	681a      	ldr	r2, [r3, #0]
  2dd1c6:	3201      	adds	r2, #1
  2dd1c8:	601a      	str	r2, [r3, #0]
  2dd1ca:	9a00      	ldr	r2, [sp, #0]
  2dd1cc:	25ab      	movs	r5, #171
  2dd1ce:	00ed      	lsls	r5, r5, #3
  2dd1d0:	5963      	ldr	r3, [r4, r5]
  2dd1d2:	4668      	mov	r0, sp
  2dd1d4:	9300      	str	r3, [sp, #0]
  2dd1d6:	5162      	str	r2, [r4, r5]
  2dd1d8:	f7a6 fcf4 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dd1dc:	1c30      	adds	r0, r6, #0
  2dd1de:	f7a6 fcf1 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2dd1e2:	5967      	ldr	r7, [r4, r5]
  2dd1e4:	2106      	movs	r1, #6
  2dd1e6:	2200      	movs	r2, #0
  2dd1e8:	6878      	ldr	r0, [r7, #4]
  2dd1ea:	f15c f895 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dd1ee:	2601      	movs	r6, #1
  2dd1f0:	ab03      	add	r3, sp, #12
  2dd1f2:	4276      	negs	r6, r6
  2dd1f4:	701e      	strb	r6, [r3, #0]
  2dd1f6:	705e      	strb	r6, [r3, #1]
  2dd1f8:	709e      	strb	r6, [r3, #2]
  2dd1fa:	70de      	strb	r6, [r3, #3]
  2dd1fc:	1c01      	adds	r1, r0, #0
  2dd1fe:	2200      	movs	r2, #0
  2dd200:	1c38      	adds	r0, r7, #0
  2dd202:	f156 fda3 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2dd206:	5967      	ldr	r7, [r4, r5]
  2dd208:	2105      	movs	r1, #5
  2dd20a:	2200      	movs	r2, #0
  2dd20c:	6878      	ldr	r0, [r7, #4]
  2dd20e:	f15c f883 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dd212:	2280      	movs	r2, #128
  2dd214:	ab02      	add	r3, sp, #8
  2dd216:	4252      	negs	r2, r2
  2dd218:	1c01      	adds	r1, r0, #0
  2dd21a:	701a      	strb	r2, [r3, #0]
  2dd21c:	705a      	strb	r2, [r3, #1]
  2dd21e:	709a      	strb	r2, [r3, #2]
  2dd220:	70de      	strb	r6, [r3, #3]
  2dd222:	1c38      	adds	r0, r7, #0
  2dd224:	2200      	movs	r2, #0
  2dd226:	f156 fd91 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  2dd22a:	5963      	ldr	r3, [r4, r5]
  2dd22c:	2102      	movs	r1, #2
  2dd22e:	2200      	movs	r2, #0
  2dd230:	6858      	ldr	r0, [r3, #4]
  2dd232:	f15c f871 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dd236:	5963      	ldr	r3, [r4, r5]
  2dd238:	1c06      	adds	r6, r0, #0
  2dd23a:	210a      	movs	r1, #10
  2dd23c:	6858      	ldr	r0, [r3, #4]
  2dd23e:	2200      	movs	r2, #0
  2dd240:	f15c f86a 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2dd244:	1c31      	adds	r1, r6, #0
  2dd246:	1c07      	adds	r7, r0, #0
  2dd248:	2200      	movs	r2, #0
  2dd24a:	4643      	mov	r3, r8
  2dd24c:	5960      	ldr	r0, [r4, r5]
  2dd24e:	f15a fe05 	bl	437e5c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIN5boost13intrusive_ptrINS0_8ITextureEEEEENS8_9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSE_>
  2dd252:	23fc      	movs	r3, #252
  2dd254:	059b      	lsls	r3, r3, #22
  2dd256:	5960      	ldr	r0, [r4, r5]
  2dd258:	1c39      	adds	r1, r7, #0
  2dd25a:	9301      	str	r3, [sp, #4]
  2dd25c:	2200      	movs	r2, #0
  2dd25e:	ab01      	add	r3, sp, #4
  2dd260:	f156 fc9a 	bl	433b98 <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterIfEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSB_>
  2dd264:	9b05      	ldr	r3, [sp, #20]
  2dd266:	6bda      	ldr	r2, [r3, #60]
  2dd268:	02d1      	lsls	r1, r2, #11
  2dd26a:	0f49      	lsrs	r1, r1, #29
  2dd26c:	2900      	cmp	r1, #0
  2dd26e:	d007      	beq.n	2dd280 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x12c>
  2dd270:	4911      	ldr	r1, [pc, #68]	(2dd2b8 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x164>)
  2dd272:	2010      	movs	r0, #16
  2dd274:	400a      	ands	r2, r1
  2dd276:	63da      	str	r2, [r3, #60]
  2dd278:	2144      	movs	r1, #68
  2dd27a:	5a5c      	ldrh	r4, [r3, r1]
  2dd27c:	4320      	orrs	r0, r4
  2dd27e:	5258      	strh	r0, [r3, r1]
  2dd280:	0d50      	lsrs	r0, r2, #21
  2dd282:	2107      	movs	r1, #7
  2dd284:	4208      	tst	r0, r1
  2dd286:	d009      	beq.n	2dd29c <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x148>
  2dd288:	490c      	ldr	r1, [pc, #48]	(2dd2bc <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x168>)
  2dd28a:	400a      	ands	r2, r1
  2dd28c:	63da      	str	r2, [r3, #60]
  2dd28e:	2244      	movs	r2, #68
  2dd290:	5a98      	ldrh	r0, [r3, r2]
  2dd292:	2120      	movs	r1, #32
  2dd294:	4301      	orrs	r1, r0
  2dd296:	0409      	lsls	r1, r1, #16
  2dd298:	0c09      	lsrs	r1, r1, #16
  2dd29a:	5299      	strh	r1, [r3, r2]
  2dd29c:	9805      	ldr	r0, [sp, #20]
  2dd29e:	2800      	cmp	r0, #0
  2dd2a0:	d100      	bne.n	2dd2a4 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x150>
  2dd2a2:	e768      	b.n	2dd176 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x22>
  2dd2a4:	f7a4 ff22 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2dd2a8:	e765      	b.n	2dd176 <_ZN21CustomSkyBoxSceneNode6setTexEPKc+0x22>
  2dd2aa:	46c0      	nop			(mov r8, r8)
  2dd2ac:	00000564 	.word	0x00000564
  2dd2b0:	00000574 	.word	0x00000574
  2dd2b4:	000179bc 	.word	0x000179bc
  2dd2b8:	ffe3ffff 	.word	0xffe3ffff
  2dd2bc:	ff1fffff 	.word	0xff1fffff
