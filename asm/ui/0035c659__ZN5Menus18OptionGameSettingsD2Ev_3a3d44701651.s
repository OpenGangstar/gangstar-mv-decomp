/* _ZN5Menus18OptionGameSettingsD2Ev
 * Menus::OptionGameSettings::~OptionGameSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67290
 * Address: 0x0035c659  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67290
 * Status: analysis listing
 */

0035c658 <_ZN5Menus18OptionGameSettingsD2Ev>:
  35c658:	b5f0      	push	{r4, r5, r6, r7, lr}
  35c65a:	4657      	mov	r7, sl
  35c65c:	464e      	mov	r6, r9
  35c65e:	4645      	mov	r5, r8
  35c660:	b4e0      	push	{r5, r6, r7}
  35c662:	4a20      	ldr	r2, [pc, #128]	(35c6e4 <_ZN5Menus18OptionGameSettingsD2Ev+0x8c>)
  35c664:	4b20      	ldr	r3, [pc, #128]	(35c6e8 <_ZN5Menus18OptionGameSettingsD2Ev+0x90>)
  35c666:	1c06      	adds	r6, r0, #0
  35c668:	4691      	mov	r9, r2
  35c66a:	44f9      	add	r9, pc
  35c66c:	464a      	mov	r2, r9
  35c66e:	58d3      	ldr	r3, [r2, r3]
  35c670:	3308      	adds	r3, #8
  35c672:	6003      	str	r3, [r0, #0]
  35c674:	f7ac fb88 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35c678:	23ec      	movs	r3, #236
  35c67a:	009b      	lsls	r3, r3, #2
  35c67c:	58c3      	ldr	r3, [r0, r3]
  35c67e:	4698      	mov	r8, r3
  35c680:	2b00      	cmp	r3, #0
  35c682:	dd0f      	ble.n	35c6a4 <_ZN5Menus18OptionGameSettingsD2Ev+0x4c>
  35c684:	2400      	movs	r4, #0
  35c686:	2794      	movs	r7, #148
  35c688:	46a2      	mov	sl, r4
  35c68a:	59f5      	ldr	r5, [r6, r7]
  35c68c:	00a3      	lsls	r3, r4, #2
  35c68e:	18ed      	adds	r5, r5, r3
  35c690:	6828      	ldr	r0, [r5, #0]
  35c692:	2800      	cmp	r0, #0
  35c694:	d001      	beq.n	35c69a <_ZN5Menus18OptionGameSettingsD2Ev+0x42>
  35c696:	f724 febf 	bl	281418 <_ZdaPv>
  35c69a:	4653      	mov	r3, sl
  35c69c:	3401      	adds	r4, #1
  35c69e:	602b      	str	r3, [r5, #0]
  35c6a0:	4544      	cmp	r4, r8
  35c6a2:	dbf2      	blt.n	35c68a <_ZN5Menus18OptionGameSettingsD2Ev+0x32>
  35c6a4:	2394      	movs	r3, #148
  35c6a6:	58f0      	ldr	r0, [r6, r3]
  35c6a8:	2800      	cmp	r0, #0
  35c6aa:	d001      	beq.n	35c6b0 <_ZN5Menus18OptionGameSettingsD2Ev+0x58>
  35c6ac:	f724 feb4 	bl	281418 <_ZdaPv>
  35c6b0:	2394      	movs	r3, #148
  35c6b2:	2200      	movs	r2, #0
  35c6b4:	50f2      	str	r2, [r6, r3]
  35c6b6:	2398      	movs	r3, #152
  35c6b8:	58f0      	ldr	r0, [r6, r3]
  35c6ba:	2800      	cmp	r0, #0
  35c6bc:	d001      	beq.n	35c6c2 <_ZN5Menus18OptionGameSettingsD2Ev+0x6a>
  35c6be:	f724 feab 	bl	281418 <_ZdaPv>
  35c6c2:	2200      	movs	r2, #0
  35c6c4:	2398      	movs	r3, #152
  35c6c6:	50f2      	str	r2, [r6, r3]
  35c6c8:	4b08      	ldr	r3, [pc, #32]	(35c6ec <_ZN5Menus18OptionGameSettingsD2Ev+0x94>)
  35c6ca:	464a      	mov	r2, r9
  35c6cc:	1c30      	adds	r0, r6, #0
  35c6ce:	58d3      	ldr	r3, [r2, r3]
  35c6d0:	3308      	adds	r3, #8
  35c6d2:	6033      	str	r3, [r6, #0]
  35c6d4:	f7ff fd5c 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c6d8:	1c30      	adds	r0, r6, #0
  35c6da:	bc1c      	pop	{r2, r3, r4}
  35c6dc:	4690      	mov	r8, r2
  35c6de:	4699      	mov	r9, r3
  35c6e0:	46a2      	mov	sl, r4
  35c6e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35c6e4:	0031751a 	.word	0x0031751a
  35c6e8:	00000bf0 	.word	0x00000bf0
  35c6ec:	000032c4 	.word	0x000032c4
