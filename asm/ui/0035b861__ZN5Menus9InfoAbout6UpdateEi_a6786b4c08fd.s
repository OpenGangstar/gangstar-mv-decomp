/* _ZN5Menus9InfoAbout6UpdateEi
 * Menus::InfoAbout::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52336
 * Address: 0x0035b861  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52336
 * Status: analysis listing
 */

0035b860 <_ZN5Menus9InfoAbout6UpdateEi>:
  35b860:	b530      	push	{r4, r5, lr}
  35b862:	b083      	sub	sp, #12
  35b864:	1c05      	adds	r5, r0, #0
  35b866:	f7ff fff5 	bl	35b854 <_ZN5Menus5Infos6UpdateEi>
  35b86a:	2371      	movs	r3, #113
  35b86c:	4c1a      	ldr	r4, [pc, #104]	(35b8d8 <_ZN5Menus9InfoAbout6UpdateEi+0x78>)
  35b86e:	5cea      	ldrb	r2, [r5, r3]
  35b870:	447c      	add	r4, pc
  35b872:	2a00      	cmp	r2, #0
  35b874:	d101      	bne.n	35b87a <_ZN5Menus9InfoAbout6UpdateEi+0x1a>
  35b876:	b003      	add	sp, #12
  35b878:	bd30      	pop	{r4, r5, pc}
  35b87a:	2200      	movs	r2, #0
  35b87c:	54ea      	strb	r2, [r5, r3]
  35b87e:	f7fa fb2d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b882:	4916      	ldr	r1, [pc, #88]	(35b8dc <_ZN5Menus9InfoAbout6UpdateEi+0x7c>)
  35b884:	1861      	adds	r1, r4, r1
  35b886:	f7f9 fd4d 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35b88a:	f7fd f95d 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35b88e:	1e04      	subs	r4, r0, #0
  35b890:	d019      	beq.n	35b8c6 <_ZN5Menus9InfoAbout6UpdateEi+0x66>
  35b892:	f7fa fb23 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b896:	23f6      	movs	r3, #246
  35b898:	005b      	lsls	r3, r3, #1
  35b89a:	58c3      	ldr	r3, [r0, r3]
  35b89c:	2400      	movs	r4, #0
  35b89e:	2b0e      	cmp	r3, #14
  35b8a0:	dd03      	ble.n	35b8aa <_ZN5Menus9InfoAbout6UpdateEi+0x4a>
  35b8a2:	23f4      	movs	r3, #244
  35b8a4:	005b      	lsls	r3, r3, #1
  35b8a6:	58c3      	ldr	r3, [r0, r3]
  35b8a8:	6b9c      	ldr	r4, [r3, #56]
  35b8aa:	f729 fb77 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b8ae:	2300      	movs	r3, #0
  35b8b0:	2160      	movs	r1, #96
  35b8b2:	2200      	movs	r2, #0
  35b8b4:	9300      	str	r3, [sp, #0]
  35b8b6:	f013 f839 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b8ba:	1c20      	adds	r0, r4, #0
  35b8bc:	f002 fc8a 	bl	35e1d4 <_ZNK7Widgets5About6GetURLEv>
  35b8c0:	f7fd f91e 	bl	358b00 <_Z11openBrowserPKc>
  35b8c4:	e7d7      	b.n	35b876 <_ZN5Menus9InfoAbout6UpdateEi+0x16>
  35b8c6:	f729 fb69 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b8ca:	215d      	movs	r1, #93
  35b8cc:	2200      	movs	r2, #0
  35b8ce:	2300      	movs	r3, #0
  35b8d0:	9400      	str	r4, [sp, #0]
  35b8d2:	f013 f82b 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b8d6:	e7ce      	b.n	35b876 <_ZN5Menus9InfoAbout6UpdateEi+0x16>
  35b8d8:	00318314 	.word	0x00318314
  35b8dc:	fff453bc 	.word	0xfff453bc
