/* _ZN17TouchScreenIPhoneC1Effff
 * TouchScreenIPhone::TouchScreenIPhone(float, float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57194
 * Address: 0x00368209  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenIPhone
 * Source file candidate: TouchScreenIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57194
 * Status: analysis listing
 */

00368208 <_ZN17TouchScreenIPhoneC1Effff>:
  368208:	b5f0      	push	{r4, r5, r6, r7, lr}
  36820a:	4647      	mov	r7, r8
  36820c:	b480      	push	{r7}
  36820e:	4d15      	ldr	r5, [pc, #84]	(368264 <_ZN17TouchScreenIPhoneC1Effff+0x5c>)
  368210:	1c04      	adds	r4, r0, #0
  368212:	1c0e      	adds	r6, r1, #0
  368214:	4690      	mov	r8, r2
  368216:	1c1f      	adds	r7, r3, #0
  368218:	f7fe ff06 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  36821c:	4b12      	ldr	r3, [pc, #72]	(368268 <_ZN17TouchScreenIPhoneC1Effff+0x60>)
  36821e:	447d      	add	r5, pc
  368220:	1c30      	adds	r0, r6, #0
  368222:	58eb      	ldr	r3, [r5, r3]
  368224:	3308      	adds	r3, #8
  368226:	6023      	str	r3, [r4, #0]
  368228:	f716 ebb4 	blx	27e994 <_stack+0x1fe994>
  36822c:	23ec      	movs	r3, #236
  36822e:	005b      	lsls	r3, r3, #1
  368230:	52e0      	strh	r0, [r4, r3]
  368232:	1c38      	adds	r0, r7, #0
  368234:	f716 ebae 	blx	27e994 <_stack+0x1fe994>
  368238:	23ed      	movs	r3, #237
  36823a:	005b      	lsls	r3, r3, #1
  36823c:	52e0      	strh	r0, [r4, r3]
  36823e:	4640      	mov	r0, r8
  368240:	f716 eba8 	blx	27e994 <_stack+0x1fe994>
  368244:	23ee      	movs	r3, #238
  368246:	005b      	lsls	r3, r3, #1
  368248:	52e0      	strh	r0, [r4, r3]
  36824a:	9806      	ldr	r0, [sp, #24]
  36824c:	f716 eba2 	blx	27e994 <_stack+0x1fe994>
  368250:	23ef      	movs	r3, #239
  368252:	005b      	lsls	r3, r3, #1
  368254:	52e0      	strh	r0, [r4, r3]
  368256:	4b05      	ldr	r3, [pc, #20]	(36826c <_ZN17TouchScreenIPhoneC1Effff+0x64>)
  368258:	1c20      	adds	r0, r4, #0
  36825a:	58eb      	ldr	r3, [r5, r3]
  36825c:	601c      	str	r4, [r3, #0]
  36825e:	bc04      	pop	{r2}
  368260:	4690      	mov	r8, r2
  368262:	bdf0      	pop	{r4, r5, r6, r7, pc}
  368264:	0030b966 	.word	0x0030b966
  368268:	00001514 	.word	0x00001514
  36826c:	00000554 	.word	0x00000554
