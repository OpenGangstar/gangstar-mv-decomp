/* _ZN15CControlManagerC2Ev
 * CControlManager::CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63228
 * Address: 0x002c15ed  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63228
 * Status: analysis listing
 */

002c15ec <_ZN15CControlManagerC2Ev>:
  2c15ec:	b570      	push	{r4, r5, r6, lr}
  2c15ee:	4b20      	ldr	r3, [pc, #128]	(2c1670 <_ZN15CControlManagerC2Ev+0x84>)
  2c15f0:	4d20      	ldr	r5, [pc, #128]	(2c1674 <_ZN15CControlManagerC2Ev+0x88>)
  2c15f2:	2101      	movs	r1, #1
  2c15f4:	447b      	add	r3, pc
  2c15f6:	2200      	movs	r2, #0
  2c15f8:	195d      	adds	r5, r3, r5
  2c15fa:	7681      	strb	r1, [r0, #26]
  2c15fc:	4249      	negs	r1, r1
  2c15fe:	1c04      	adds	r4, r0, #0
  2c1600:	6002      	str	r2, [r0, #0]
  2c1602:	6042      	str	r2, [r0, #4]
  2c1604:	6082      	str	r2, [r0, #8]
  2c1606:	6102      	str	r2, [r0, #16]
  2c1608:	7602      	strb	r2, [r0, #24]
  2c160a:	7642      	strb	r2, [r0, #25]
  2c160c:	76c2      	strb	r2, [r0, #27]
  2c160e:	61c2      	str	r2, [r0, #28]
  2c1610:	6201      	str	r1, [r0, #32]
  2c1612:	6242      	str	r2, [r0, #36]
  2c1614:	1c29      	adds	r1, r5, #0
  2c1616:	2228      	movs	r2, #40
  2c1618:	2010      	movs	r0, #16
  2c161a:	2301      	movs	r3, #1
  2c161c:	f7bf ff80 	bl	281520 <_Z11CustomAllocjPKcii>
  2c1620:	1c06      	adds	r6, r0, #0
  2c1622:	f001 fa5d 	bl	2c2ae0 <_ZN20OnFootControlHandlerC1Ev>
  2c1626:	1c29      	adds	r1, r5, #0
  2c1628:	6066      	str	r6, [r4, #4]
  2c162a:	2229      	movs	r2, #41
  2c162c:	2301      	movs	r3, #1
  2c162e:	2024      	movs	r0, #36
  2c1630:	f7bf ff76 	bl	281520 <_Z11CustomAllocjPKcii>
  2c1634:	1c06      	adds	r6, r0, #0
  2c1636:	f000 f847 	bl	2c16c8 <_ZN21DrivingControlHandlerC1Ev>
  2c163a:	1c29      	adds	r1, r5, #0
  2c163c:	60a6      	str	r6, [r4, #8]
  2c163e:	222a      	movs	r2, #42
  2c1640:	2301      	movs	r3, #1
  2c1642:	2028      	movs	r0, #40
  2c1644:	f7bf ff6c 	bl	281520 <_Z11CustomAllocjPKcii>
  2c1648:	1c06      	adds	r6, r0, #0
  2c164a:	f000 fdbf 	bl	2c21cc <_ZN20FlyingControlHandlerC1Ev>
  2c164e:	1c29      	adds	r1, r5, #0
  2c1650:	222b      	movs	r2, #43
  2c1652:	2301      	movs	r3, #1
  2c1654:	60e6      	str	r6, [r4, #12]
  2c1656:	2008      	movs	r0, #8
  2c1658:	f7bf ff62 	bl	281520 <_Z11CustomAllocjPKcii>
  2c165c:	1c05      	adds	r5, r0, #0
  2c165e:	f001 fdf1 	bl	2c3244 <_ZN20SniperControlHandlerC1Ev>
  2c1662:	6125      	str	r5, [r4, #16]
  2c1664:	1c20      	adds	r0, r4, #0
  2c1666:	f7ff fd1f 	bl	2c10a8 <_ZN15CControlManager4initEv>
  2c166a:	1c20      	adds	r0, r4, #0
  2c166c:	bd70      	pop	{r4, r5, r6, pc}
  2c166e:	46c0      	nop			(mov r8, r8)
  2c1670:	003b2590 	.word	0x003b2590
  2c1674:	fff46350 	.word	0xfff46350
