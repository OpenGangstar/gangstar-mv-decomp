/* _ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti
 * Menus::BlockingTutorial::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63032
 * Address: 0x003594a5  Size: 0x5a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63032
 * Status: analysis listing
 */

003594a4 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti>:
  3594a4:	b530      	push	{r4, r5, lr}
  3594a6:	b083      	sub	sp, #12
  3594a8:	1c0c      	adds	r4, r1, #0
  3594aa:	1c15      	adds	r5, r2, #0
  3594ac:	f7ff ffce 	bl	35944c <_ZN5Menus8Tutorial6NotifyEPK10MenuWidgeti>
  3594b0:	2301      	movs	r3, #1
  3594b2:	2800      	cmp	r0, #0
  3594b4:	d002      	beq.n	3594bc <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x18>
  3594b6:	b003      	add	sp, #12
  3594b8:	1c18      	adds	r0, r3, #0
  3594ba:	bd30      	pop	{r4, r5, pc}
  3594bc:	f7fc fd0e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3594c0:	23f6      	movs	r3, #246
  3594c2:	005b      	lsls	r3, r3, #1
  3594c4:	58c2      	ldr	r2, [r0, r3]
  3594c6:	2300      	movs	r3, #0
  3594c8:	2a18      	cmp	r2, #24
  3594ca:	dc03      	bgt.n	3594d4 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x30>
  3594cc:	42a3      	cmp	r3, r4
  3594ce:	d007      	beq.n	3594e0 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x3c>
  3594d0:	2300      	movs	r3, #0
  3594d2:	e7f0      	b.n	3594b6 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x12>
  3594d4:	23f4      	movs	r3, #244
  3594d6:	005b      	lsls	r3, r3, #1
  3594d8:	58c3      	ldr	r3, [r0, r3]
  3594da:	6e1b      	ldr	r3, [r3, #96]
  3594dc:	42a3      	cmp	r3, r4
  3594de:	d1f7      	bne.n	3594d0 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x2c>
  3594e0:	2d01      	cmp	r5, #1
  3594e2:	d1f5      	bne.n	3594d0 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x2c>
  3594e4:	2101      	movs	r1, #1
  3594e6:	f7fb ff23 	bl	355330 <_ZN11MenuManager3popEb>
  3594ea:	f72b fd57 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3594ee:	2300      	movs	r3, #0
  3594f0:	216b      	movs	r1, #107
  3594f2:	2200      	movs	r2, #0
  3594f4:	9300      	str	r3, [sp, #0]
  3594f6:	f015 fa19 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  3594fa:	2301      	movs	r3, #1
  3594fc:	e7db      	b.n	3594b6 <_ZN5Menus16BlockingTutorial6NotifyEPK10MenuWidgeti+0x12>
