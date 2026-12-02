/* _ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf
 * AnimatableType<glitch::core::vector3d<float> >::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70825
 * Address: 0x0035050d  Size: 0x1a2
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatableType; source-marker subsystem differs:core
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70825
 * Status: analysis listing
 */

0035050c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf>:
  35050c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  35050e:	4657      	mov	r7, sl
  350510:	4646      	mov	r6, r8
  350512:	b4c0      	push	{r6, r7}
  350514:	6a83      	ldr	r3, [r0, #40]
  350516:	1c04      	adds	r4, r0, #0
  350518:	1c0d      	adds	r5, r1, #0
  35051a:	2b02      	cmp	r3, #2
  35051c:	d043      	beq.n	3505a6 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x9a>
  35051e:	2b02      	cmp	r3, #2
  350520:	dd1d      	ble.n	35055e <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x52>
  350522:	2b03      	cmp	r3, #3
  350524:	d021      	beq.n	35056a <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x5e>
  350526:	2b04      	cmp	r3, #4
  350528:	d11b      	bne.n	350562 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x56>
  35052a:	6b26      	ldr	r6, [r4, #48]
  35052c:	2100      	movs	r1, #0
  35052e:	1c30      	adds	r0, r6, #0
  350530:	f72e e982 	blx	27e838 <_stack+0x1fe838>
  350534:	2800      	cmp	r0, #0
  350536:	d000      	beq.n	35053a <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x2e>
  350538:	e09a      	b.n	350670 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x164>
  35053a:	6a65      	ldr	r5, [r4, #36]
  35053c:	21fe      	movs	r1, #254
  35053e:	1c28      	adds	r0, r5, #0
  350540:	0589      	lsls	r1, r1, #22
  350542:	f72e e97a 	blx	27e838 <_stack+0x1fe838>
  350546:	2800      	cmp	r0, #0
  350548:	d105      	bne.n	350556 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x4a>
  35054a:	6b20      	ldr	r0, [r4, #48]
  35054c:	2100      	movs	r1, #0
  35054e:	f72e e818 	blx	27e580 <_stack+0x1fe580>
  350552:	2800      	cmp	r0, #0
  350554:	d03e      	beq.n	3505d4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc8>
  350556:	25fe      	movs	r5, #254
  350558:	05ad      	lsls	r5, r5, #22
  35055a:	6265      	str	r5, [r4, #36]
  35055c:	e03a      	b.n	3505d4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc8>
  35055e:	2b01      	cmp	r3, #1
  350560:	d0e3      	beq.n	35052a <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x1e>
  350562:	bc0c      	pop	{r2, r3}
  350564:	4690      	mov	r8, r2
  350566:	469a      	mov	sl, r3
  350568:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  35056a:	232c      	movs	r3, #44
  35056c:	5cc3      	ldrb	r3, [r0, r3]
  35056e:	2b00      	cmp	r3, #0
  350570:	d066      	beq.n	350640 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x134>
  350572:	6b06      	ldr	r6, [r0, #48]
  350574:	2100      	movs	r1, #0
  350576:	1c30      	adds	r0, r6, #0
  350578:	f72e e95e 	blx	27e838 <_stack+0x1fe838>
  35057c:	2800      	cmp	r0, #0
  35057e:	d000      	beq.n	350582 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x76>
  350580:	e08b      	b.n	35069a <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x18e>
  350582:	6a65      	ldr	r5, [r4, #36]
  350584:	21fe      	movs	r1, #254
  350586:	1c28      	adds	r0, r5, #0
  350588:	0589      	lsls	r1, r1, #22
  35058a:	f72e e956 	blx	27e838 <_stack+0x1fe838>
  35058e:	2800      	cmp	r0, #0
  350590:	d105      	bne.n	35059e <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x92>
  350592:	6b20      	ldr	r0, [r4, #48]
  350594:	2100      	movs	r1, #0
  350596:	f72d eff4 	blx	27e580 <_stack+0x1fe580>
  35059a:	2800      	cmp	r0, #0
  35059c:	d01a      	beq.n	3505d4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc8>
  35059e:	2200      	movs	r2, #0
  3505a0:	232c      	movs	r3, #44
  3505a2:	54e2      	strb	r2, [r4, r3]
  3505a4:	e7d7      	b.n	350556 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x4a>
  3505a6:	6b06      	ldr	r6, [r0, #48]
  3505a8:	2100      	movs	r1, #0
  3505aa:	1c30      	adds	r0, r6, #0
  3505ac:	f72e e944 	blx	27e838 <_stack+0x1fe838>
  3505b0:	2800      	cmp	r0, #0
  3505b2:	d13b      	bne.n	35062c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x120>
  3505b4:	6a65      	ldr	r5, [r4, #36]
  3505b6:	21fe      	movs	r1, #254
  3505b8:	1c28      	adds	r0, r5, #0
  3505ba:	0589      	lsls	r1, r1, #22
  3505bc:	f72e e93c 	blx	27e838 <_stack+0x1fe838>
  3505c0:	2800      	cmp	r0, #0
  3505c2:	d105      	bne.n	3505d0 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc4>
  3505c4:	6b20      	ldr	r0, [r4, #48]
  3505c6:	2100      	movs	r1, #0
  3505c8:	f72d efda 	blx	27e580 <_stack+0x1fe580>
  3505cc:	2800      	cmp	r0, #0
  3505ce:	d001      	beq.n	3505d4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc8>
  3505d0:	2500      	movs	r5, #0
  3505d2:	6265      	str	r5, [r4, #36]
  3505d4:	6866      	ldr	r6, [r4, #4]
  3505d6:	6823      	ldr	r3, [r4, #0]
  3505d8:	6920      	ldr	r0, [r4, #16]
  3505da:	1c31      	adds	r1, r6, #0
  3505dc:	469a      	mov	sl, r3
  3505de:	f72e e962 	blx	27e8a4 <_stack+0x1fe8a4>
  3505e2:	1c29      	adds	r1, r5, #0
  3505e4:	f72e edd2 	blx	27f18c <_stack+0x1ff18c>
  3505e8:	1c01      	adds	r1, r0, #0
  3505ea:	1c30      	adds	r0, r6, #0
  3505ec:	f72e ecf6 	blx	27efdc <_stack+0x1fefdc>
  3505f0:	68a7      	ldr	r7, [r4, #8]
  3505f2:	4680      	mov	r8, r0
  3505f4:	6960      	ldr	r0, [r4, #20]
  3505f6:	1c39      	adds	r1, r7, #0
  3505f8:	f72e e954 	blx	27e8a4 <_stack+0x1fe8a4>
  3505fc:	1c29      	adds	r1, r5, #0
  3505fe:	f72e edc6 	blx	27f18c <_stack+0x1ff18c>
  350602:	1c01      	adds	r1, r0, #0
  350604:	1c38      	adds	r0, r7, #0
  350606:	f72e ecea 	blx	27efdc <_stack+0x1fefdc>
  35060a:	4651      	mov	r1, sl
  35060c:	1c06      	adds	r6, r0, #0
  35060e:	68e0      	ldr	r0, [r4, #12]
  350610:	f72e e948 	blx	27e8a4 <_stack+0x1fe8a4>
  350614:	1c29      	adds	r1, r5, #0
  350616:	f72e edba 	blx	27f18c <_stack+0x1ff18c>
  35061a:	1c01      	adds	r1, r0, #0
  35061c:	4650      	mov	r0, sl
  35061e:	f72e ecde 	blx	27efdc <_stack+0x1fefdc>
  350622:	4643      	mov	r3, r8
  350624:	61a0      	str	r0, [r4, #24]
  350626:	61e3      	str	r3, [r4, #28]
  350628:	6226      	str	r6, [r4, #32]
  35062a:	e79a      	b.n	350562 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x56>
  35062c:	1c28      	adds	r0, r5, #0
  35062e:	1c31      	adds	r1, r6, #0
  350630:	f72e ed40 	blx	27f0b4 <_stack+0x1ff0b4>
  350634:	6a61      	ldr	r1, [r4, #36]
  350636:	f72e ecd2 	blx	27efdc <_stack+0x1fefdc>
  35063a:	1c05      	adds	r5, r0, #0
  35063c:	6260      	str	r0, [r4, #36]
  35063e:	e7ba      	b.n	3505b6 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xaa>
  350640:	6b06      	ldr	r6, [r0, #48]
  350642:	2100      	movs	r1, #0
  350644:	1c30      	adds	r0, r6, #0
  350646:	f72e e8f8 	blx	27e838 <_stack+0x1fe838>
  35064a:	2800      	cmp	r0, #0
  35064c:	d11a      	bne.n	350684 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x178>
  35064e:	6a65      	ldr	r5, [r4, #36]
  350650:	1c28      	adds	r0, r5, #0
  350652:	2100      	movs	r1, #0
  350654:	f72e eac4 	blx	27ebe0 <_stack+0x1febe0>
  350658:	2800      	cmp	r0, #0
  35065a:	d105      	bne.n	350668 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x15c>
  35065c:	6b20      	ldr	r0, [r4, #48]
  35065e:	2100      	movs	r1, #0
  350660:	f72d ef8e 	blx	27e580 <_stack+0x1fe580>
  350664:	2800      	cmp	r0, #0
  350666:	d0b5      	beq.n	3505d4 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc8>
  350668:	2201      	movs	r2, #1
  35066a:	232c      	movs	r3, #44
  35066c:	54e2      	strb	r2, [r4, r3]
  35066e:	e7af      	b.n	3505d0 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0xc4>
  350670:	1c28      	adds	r0, r5, #0
  350672:	1c31      	adds	r1, r6, #0
  350674:	f72e ed1e 	blx	27f0b4 <_stack+0x1ff0b4>
  350678:	6a61      	ldr	r1, [r4, #36]
  35067a:	f72e ecb0 	blx	27efdc <_stack+0x1fefdc>
  35067e:	1c05      	adds	r5, r0, #0
  350680:	6260      	str	r0, [r4, #36]
  350682:	e75b      	b.n	35053c <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x30>
  350684:	1c28      	adds	r0, r5, #0
  350686:	1c31      	adds	r1, r6, #0
  350688:	f72e ed14 	blx	27f0b4 <_stack+0x1ff0b4>
  35068c:	1c01      	adds	r1, r0, #0
  35068e:	6a60      	ldr	r0, [r4, #36]
  350690:	f72e e908 	blx	27e8a4 <_stack+0x1fe8a4>
  350694:	1c05      	adds	r5, r0, #0
  350696:	6260      	str	r0, [r4, #36]
  350698:	e7da      	b.n	350650 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x144>
  35069a:	1c28      	adds	r0, r5, #0
  35069c:	1c31      	adds	r1, r6, #0
  35069e:	f72e ed0a 	blx	27f0b4 <_stack+0x1ff0b4>
  3506a2:	6a61      	ldr	r1, [r4, #36]
  3506a4:	f72e ec9a 	blx	27efdc <_stack+0x1fefdc>
  3506a8:	1c05      	adds	r5, r0, #0
  3506aa:	6260      	str	r0, [r4, #36]
  3506ac:	e76a      	b.n	350584 <_ZN14AnimatableTypeIN6glitch4core8vector3dIfEEE6updateEf+0x78>
