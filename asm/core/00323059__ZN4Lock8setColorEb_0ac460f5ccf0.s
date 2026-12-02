/* _ZN4Lock8setColorEb
 * Lock::setColor(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69035
 * Address: 0x00323059  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69035
 * Status: analysis listing
 */

00323058 <_ZN4Lock8setColorEb>:
  323058:	b5f0      	push	{r4, r5, r6, r7, lr}
  32305a:	4647      	mov	r7, r8
  32305c:	b480      	push	{r7}
  32305e:	4b33      	ldr	r3, [pc, #204]	(32312c <_ZN4Lock8setColorEb+0xd4>)
  323060:	b082      	sub	sp, #8
  323062:	1c04      	adds	r4, r0, #0
  323064:	447b      	add	r3, pc
  323066:	2900      	cmp	r1, #0
  323068:	d01d      	beq.n	3230a6 <_ZN4Lock8setColorEb+0x4e>
  32306a:	4a31      	ldr	r2, [pc, #196]	(323130 <_ZN4Lock8setColorEb+0xd8>)
  32306c:	25ff      	movs	r5, #255
  32306e:	589b      	ldr	r3, [r3, r2]
  323070:	681a      	ldr	r2, [r3, #0]
  323072:	4b30      	ldr	r3, [pc, #192]	(323134 <_ZN4Lock8setColorEb+0xdc>)
  323074:	5cd3      	ldrb	r3, [r2, r3]
  323076:	2b00      	cmp	r3, #0
  323078:	d055      	beq.n	323126 <_ZN4Lock8setColorEb+0xce>
  32307a:	68e4      	ldr	r4, [r4, #12]
  32307c:	2106      	movs	r1, #6
  32307e:	2200      	movs	r2, #0
  323080:	6860      	ldr	r0, [r4, #4]
  323082:	f116 f949 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  323086:	2201      	movs	r2, #1
  323088:	ab01      	add	r3, sp, #4
  32308a:	4252      	negs	r2, r2
  32308c:	1c01      	adds	r1, r0, #0
  32308e:	701a      	strb	r2, [r3, #0]
  323090:	705a      	strb	r2, [r3, #1]
  323092:	709a      	strb	r2, [r3, #2]
  323094:	70dd      	strb	r5, [r3, #3]
  323096:	1c20      	adds	r0, r4, #0
  323098:	2200      	movs	r2, #0
  32309a:	f110 fe57 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  32309e:	b002      	add	sp, #8
  3230a0:	bc04      	pop	{r2}
  3230a2:	4690      	mov	r8, r2
  3230a4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3230a6:	4a22      	ldr	r2, [pc, #136]	(323130 <_ZN4Lock8setColorEb+0xd8>)
  3230a8:	25ff      	movs	r5, #255
  3230aa:	589b      	ldr	r3, [r3, r2]
  3230ac:	681a      	ldr	r2, [r3, #0]
  3230ae:	4b21      	ldr	r3, [pc, #132]	(323134 <_ZN4Lock8setColorEb+0xdc>)
  3230b0:	5cd3      	ldrb	r3, [r2, r3]
  3230b2:	2b00      	cmp	r3, #0
  3230b4:	d035      	beq.n	323122 <_ZN4Lock8setColorEb+0xca>
  3230b6:	6860      	ldr	r0, [r4, #4]
  3230b8:	2384      	movs	r3, #132
  3230ba:	6802      	ldr	r2, [r0, #0]
  3230bc:	58d3      	ldr	r3, [r2, r3]
  3230be:	4798      	blx	r3
  3230c0:	1c06      	adds	r6, r0, #0
  3230c2:	6860      	ldr	r0, [r4, #4]
  3230c4:	2380      	movs	r3, #128
  3230c6:	6802      	ldr	r2, [r0, #0]
  3230c8:	58d3      	ldr	r3, [r2, r3]
  3230ca:	4798      	blx	r3
  3230cc:	68e4      	ldr	r4, [r4, #12]
  3230ce:	2200      	movs	r2, #0
  3230d0:	2106      	movs	r1, #6
  3230d2:	4680      	mov	r8, r0
  3230d4:	6860      	ldr	r0, [r4, #4]
  3230d6:	f116 f91f 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  3230da:	1c07      	adds	r7, r0, #0
  3230dc:	1c30      	adds	r0, r6, #0
  3230de:	f75b ee58 	blx	27ed90 <_stack+0x1fed90>
  3230e2:	1c06      	adds	r6, r0, #0
  3230e4:	4640      	mov	r0, r8
  3230e6:	f75b ee54 	blx	27ed90 <_stack+0x1fed90>
  3230ea:	1c01      	adds	r1, r0, #0
  3230ec:	1c30      	adds	r0, r6, #0
  3230ee:	f75b efe2 	blx	27f0b4 <_stack+0x1ff0b4>
  3230f2:	1c01      	adds	r1, r0, #0
  3230f4:	20fe      	movs	r0, #254
  3230f6:	0580      	lsls	r0, r0, #22
  3230f8:	f75b ebd4 	blx	27e8a4 <_stack+0x1fe8a4>
  3230fc:	490e      	ldr	r1, [pc, #56]	(323138 <_ZN4Lock8setColorEb+0xe0>)
  3230fe:	f75c e846 	blx	27f18c <_stack+0x1ff18c>
  323102:	f75b ec48 	blx	27e994 <_stack+0x1fe994>
  323106:	0600      	lsls	r0, r0, #24
  323108:	466b      	mov	r3, sp
  32310a:	0e00      	lsrs	r0, r0, #24
  32310c:	7018      	strb	r0, [r3, #0]
  32310e:	2200      	movs	r2, #0
  323110:	43c0      	mvns	r0, r0
  323112:	7058      	strb	r0, [r3, #1]
  323114:	709a      	strb	r2, [r3, #2]
  323116:	70dd      	strb	r5, [r3, #3]
  323118:	1c20      	adds	r0, r4, #0
  32311a:	1c39      	adds	r1, r7, #0
  32311c:	f110 fe16 	bl	433d4c <_ZN6glitch5video6detail19IMaterialParametersINS0_9CMaterialENS_24ISharedMemoryBlockHeaderIS3_EEE12setParameterINS0_6SColorEEEN5boost9enable_ifINS1_36SIsValidSetMaterialParamaterOverloadIT_EEbE4typeEtjRKSC_>
  323120:	e7bd      	b.n	32309e <_ZN4Lock8setColorEb+0x46>
  323122:	2550      	movs	r5, #80
  323124:	e7c7      	b.n	3230b6 <_ZN4Lock8setColorEb+0x5e>
  323126:	2550      	movs	r5, #80
  323128:	e7a7      	b.n	32307a <_ZN4Lock8setColorEb+0x22>
  32312a:	46c0      	nop			(mov r8, r8)
  32312c:	00350b20 	.word	0x00350b20
  323130:	00002844 	.word	0x00002844
  323134:	0000067a 	.word	0x0000067a
  323138:	437f0000 	.word	0x437f0000
