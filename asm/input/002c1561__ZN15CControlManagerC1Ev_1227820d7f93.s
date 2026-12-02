/* _ZN15CControlManagerC1Ev
 * CControlManager::CControlManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71199
 * Address: 0x002c1561  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71199
 * Status: analysis listing
 */

002c1560 <_ZN15CControlManagerC1Ev>:
  2c1560:	b570      	push	{r4, r5, r6, lr}
  2c1562:	4b20      	ldr	r3, [pc, #128]	(2c15e4 <_ZN15CControlManagerC1Ev+0x84>)
  2c1564:	4d20      	ldr	r5, [pc, #128]	(2c15e8 <_ZN15CControlManagerC1Ev+0x88>)
  2c1566:	2101      	movs	r1, #1
  2c1568:	447b      	add	r3, pc
  2c156a:	2200      	movs	r2, #0
  2c156c:	195d      	adds	r5, r3, r5
  2c156e:	7681      	strb	r1, [r0, #26]
  2c1570:	4249      	negs	r1, r1
  2c1572:	1c04      	adds	r4, r0, #0
  2c1574:	6002      	str	r2, [r0, #0]
  2c1576:	6042      	str	r2, [r0, #4]
  2c1578:	6082      	str	r2, [r0, #8]
  2c157a:	6102      	str	r2, [r0, #16]
  2c157c:	7602      	strb	r2, [r0, #24]
  2c157e:	7642      	strb	r2, [r0, #25]
  2c1580:	76c2      	strb	r2, [r0, #27]
  2c1582:	61c2      	str	r2, [r0, #28]
  2c1584:	6201      	str	r1, [r0, #32]
  2c1586:	6242      	str	r2, [r0, #36]
  2c1588:	1c29      	adds	r1, r5, #0
  2c158a:	2228      	movs	r2, #40
  2c158c:	2010      	movs	r0, #16
  2c158e:	2301      	movs	r3, #1
  2c1590:	f7bf ffc6 	bl	281520 <_Z11CustomAllocjPKcii>
  2c1594:	1c06      	adds	r6, r0, #0
  2c1596:	f001 faa3 	bl	2c2ae0 <_ZN20OnFootControlHandlerC1Ev>
  2c159a:	1c29      	adds	r1, r5, #0
  2c159c:	6066      	str	r6, [r4, #4]
  2c159e:	2229      	movs	r2, #41
  2c15a0:	2301      	movs	r3, #1
  2c15a2:	2024      	movs	r0, #36
  2c15a4:	f7bf ffbc 	bl	281520 <_Z11CustomAllocjPKcii>
  2c15a8:	1c06      	adds	r6, r0, #0
  2c15aa:	f000 f88d 	bl	2c16c8 <_ZN21DrivingControlHandlerC1Ev>
  2c15ae:	1c29      	adds	r1, r5, #0
  2c15b0:	60a6      	str	r6, [r4, #8]
  2c15b2:	222a      	movs	r2, #42
  2c15b4:	2301      	movs	r3, #1
  2c15b6:	2028      	movs	r0, #40
  2c15b8:	f7bf ffb2 	bl	281520 <_Z11CustomAllocjPKcii>
  2c15bc:	1c06      	adds	r6, r0, #0
  2c15be:	f000 fe05 	bl	2c21cc <_ZN20FlyingControlHandlerC1Ev>
  2c15c2:	1c29      	adds	r1, r5, #0
  2c15c4:	222b      	movs	r2, #43
  2c15c6:	2301      	movs	r3, #1
  2c15c8:	60e6      	str	r6, [r4, #12]
  2c15ca:	2008      	movs	r0, #8
  2c15cc:	f7bf ffa8 	bl	281520 <_Z11CustomAllocjPKcii>
  2c15d0:	1c05      	adds	r5, r0, #0
  2c15d2:	f001 fe37 	bl	2c3244 <_ZN20SniperControlHandlerC1Ev>
  2c15d6:	6125      	str	r5, [r4, #16]
  2c15d8:	1c20      	adds	r0, r4, #0
  2c15da:	f7ff fd65 	bl	2c10a8 <_ZN15CControlManager4initEv>
  2c15de:	1c20      	adds	r0, r4, #0
  2c15e0:	bd70      	pop	{r4, r5, r6, pc}
  2c15e2:	46c0      	nop			(mov r8, r8)
  2c15e4:	003b261c 	.word	0x003b261c
  2c15e8:	fff46350 	.word	0xfff46350
