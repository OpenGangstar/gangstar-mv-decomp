/* _ZN6GSFade6updateEP12StateMachine
 * GSFade::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46426
 * Address: 0x002997c9  Size: 0x66
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46426
 * Status: analysis listing
 */

002997c8 <_ZN6GSFade6updateEP12StateMachine>:
  2997c8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2997ca:	1c04      	adds	r4, r0, #0
  2997cc:	6900      	ldr	r0, [r0, #16]
  2997ce:	1c0f      	adds	r7, r1, #0
  2997d0:	2800      	cmp	r0, #0
  2997d2:	d003      	beq.n	2997dc <_ZN6GSFade6updateEP12StateMachine+0x14>
  2997d4:	6802      	ldr	r2, [r0, #0]
  2997d6:	23d0      	movs	r3, #208
  2997d8:	58d3      	ldr	r3, [r2, r3]
  2997da:	4798      	blx	r3
  2997dc:	68e0      	ldr	r0, [r4, #12]
  2997de:	f7e5 ecb8 	blx	27f150 <_stack+0x1ff150>
  2997e2:	1c05      	adds	r5, r0, #0
  2997e4:	1c38      	adds	r0, r7, #0
  2997e6:	1c0e      	adds	r6, r1, #0
  2997e8:	f7f4 fc54 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  2997ec:	1c0b      	adds	r3, r1, #0
  2997ee:	1c02      	adds	r2, r0, #0
  2997f0:	1c31      	adds	r1, r6, #0
  2997f2:	1c28      	adds	r0, r5, #0
  2997f4:	f7e5 e910 	blx	27ea18 <_stack+0x1fea18>
  2997f8:	f7e5 eb24 	blx	27ee44 <_stack+0x1fee44>
  2997fc:	6863      	ldr	r3, [r4, #4]
  2997fe:	60e0      	str	r0, [r4, #12]
  299800:	2b01      	cmp	r3, #1
  299802:	d002      	beq.n	29980a <_ZN6GSFade6updateEP12StateMachine+0x42>
  299804:	2800      	cmp	r0, #0
  299806:	db0c      	blt.n	299822 <_ZN6GSFade6updateEP12StateMachine+0x5a>
  299808:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29980a:	2800      	cmp	r0, #0
  29980c:	dafc      	bge.n	299808 <_ZN6GSFade6updateEP12StateMachine+0x40>
  29980e:	6920      	ldr	r0, [r4, #16]
  299810:	2800      	cmp	r0, #0
  299812:	d001      	beq.n	299818 <_ZN6GSFade6updateEP12StateMachine+0x50>
  299814:	f0ae fad6 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  299818:	f7eb fbde 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  29981c:	f7f4 fd2a 	bl	28e274 <_ZN12StateMachine8popStateEv>
  299820:	e7f2      	b.n	299808 <_ZN6GSFade6updateEP12StateMachine+0x40>
  299822:	2301      	movs	r3, #1
  299824:	6063      	str	r3, [r4, #4]
  299826:	23fa      	movs	r3, #250
  299828:	60e3      	str	r3, [r4, #12]
  29982a:	60a3      	str	r3, [r4, #8]
  29982c:	e7ec      	b.n	299808 <_ZN6GSFade6updateEP12StateMachine+0x40>
