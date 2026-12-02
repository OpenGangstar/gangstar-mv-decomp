/* _ZN5Menus18OptionGameSettingsD1Ev
 * Menus::OptionGameSettings::~OptionGameSettings()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71126
 * Address: 0x0035c5ad  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71126
 * Status: analysis listing
 */

0035c5ac <_ZN5Menus18OptionGameSettingsD1Ev>:
  35c5ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  35c5ae:	4657      	mov	r7, sl
  35c5b0:	464e      	mov	r6, r9
  35c5b2:	4645      	mov	r5, r8
  35c5b4:	b4e0      	push	{r5, r6, r7}
  35c5b6:	4a20      	ldr	r2, [pc, #128]	(35c638 <_ZN5Menus18OptionGameSettingsD1Ev+0x8c>)
  35c5b8:	4b20      	ldr	r3, [pc, #128]	(35c63c <_ZN5Menus18OptionGameSettingsD1Ev+0x90>)
  35c5ba:	1c06      	adds	r6, r0, #0
  35c5bc:	4691      	mov	r9, r2
  35c5be:	44f9      	add	r9, pc
  35c5c0:	464a      	mov	r2, r9
  35c5c2:	58d3      	ldr	r3, [r2, r3]
  35c5c4:	3308      	adds	r3, #8
  35c5c6:	6003      	str	r3, [r0, #0]
  35c5c8:	f7ac fbde 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35c5cc:	23ec      	movs	r3, #236
  35c5ce:	009b      	lsls	r3, r3, #2
  35c5d0:	58c3      	ldr	r3, [r0, r3]
  35c5d2:	4698      	mov	r8, r3
  35c5d4:	2b00      	cmp	r3, #0
  35c5d6:	dd0f      	ble.n	35c5f8 <_ZN5Menus18OptionGameSettingsD1Ev+0x4c>
  35c5d8:	2400      	movs	r4, #0
  35c5da:	2794      	movs	r7, #148
  35c5dc:	46a2      	mov	sl, r4
  35c5de:	59f5      	ldr	r5, [r6, r7]
  35c5e0:	00a3      	lsls	r3, r4, #2
  35c5e2:	18ed      	adds	r5, r5, r3
  35c5e4:	6828      	ldr	r0, [r5, #0]
  35c5e6:	2800      	cmp	r0, #0
  35c5e8:	d001      	beq.n	35c5ee <_ZN5Menus18OptionGameSettingsD1Ev+0x42>
  35c5ea:	f724 ff15 	bl	281418 <_ZdaPv>
  35c5ee:	4653      	mov	r3, sl
  35c5f0:	3401      	adds	r4, #1
  35c5f2:	602b      	str	r3, [r5, #0]
  35c5f4:	4544      	cmp	r4, r8
  35c5f6:	dbf2      	blt.n	35c5de <_ZN5Menus18OptionGameSettingsD1Ev+0x32>
  35c5f8:	2394      	movs	r3, #148
  35c5fa:	58f0      	ldr	r0, [r6, r3]
  35c5fc:	2800      	cmp	r0, #0
  35c5fe:	d001      	beq.n	35c604 <_ZN5Menus18OptionGameSettingsD1Ev+0x58>
  35c600:	f724 ff0a 	bl	281418 <_ZdaPv>
  35c604:	2394      	movs	r3, #148
  35c606:	2200      	movs	r2, #0
  35c608:	50f2      	str	r2, [r6, r3]
  35c60a:	2398      	movs	r3, #152
  35c60c:	58f0      	ldr	r0, [r6, r3]
  35c60e:	2800      	cmp	r0, #0
  35c610:	d001      	beq.n	35c616 <_ZN5Menus18OptionGameSettingsD1Ev+0x6a>
  35c612:	f724 ff01 	bl	281418 <_ZdaPv>
  35c616:	2200      	movs	r2, #0
  35c618:	2398      	movs	r3, #152
  35c61a:	50f2      	str	r2, [r6, r3]
  35c61c:	4b08      	ldr	r3, [pc, #32]	(35c640 <_ZN5Menus18OptionGameSettingsD1Ev+0x94>)
  35c61e:	464a      	mov	r2, r9
  35c620:	1c30      	adds	r0, r6, #0
  35c622:	58d3      	ldr	r3, [r2, r3]
  35c624:	3308      	adds	r3, #8
  35c626:	6033      	str	r3, [r6, #0]
  35c628:	f7ff fdb2 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c62c:	1c30      	adds	r0, r6, #0
  35c62e:	bc1c      	pop	{r2, r3, r4}
  35c630:	4690      	mov	r8, r2
  35c632:	4699      	mov	r9, r3
  35c634:	46a2      	mov	sl, r4
  35c636:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35c638:	003175c6 	.word	0x003175c6
  35c63c:	00000bf0 	.word	0x00000bf0
  35c640:	000032c4 	.word	0x000032c4
