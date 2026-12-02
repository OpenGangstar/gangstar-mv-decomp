/* _ZN5Menus9InfoAboutC1Ev
 * Menus::InfoAbout::InfoAbout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47990
 * Address: 0x0035d2b5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47990
 * Status: analysis listing
 */

0035d2b4 <_ZN5Menus9InfoAboutC1Ev>:
  35d2b4:	b530      	push	{r4, r5, lr}
  35d2b6:	4d0e      	ldr	r5, [pc, #56]	(35d2f0 <_ZN5Menus9InfoAboutC1Ev+0x3c>)
  35d2b8:	490e      	ldr	r1, [pc, #56]	(35d2f4 <_ZN5Menus9InfoAboutC1Ev+0x40>)
  35d2ba:	b083      	sub	sp, #12
  35d2bc:	447d      	add	r5, pc
  35d2be:	1869      	adds	r1, r5, r1
  35d2c0:	1c04      	adds	r4, r0, #0
  35d2c2:	f7ff ff4b 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d2c6:	4b0c      	ldr	r3, [pc, #48]	(35d2f8 <_ZN5Menus9InfoAboutC1Ev+0x44>)
  35d2c8:	2201      	movs	r2, #1
  35d2ca:	1c20      	adds	r0, r4, #0
  35d2cc:	58eb      	ldr	r3, [r5, r3]
  35d2ce:	4669      	mov	r1, sp
  35d2d0:	305c      	adds	r0, #92
  35d2d2:	3308      	adds	r3, #8
  35d2d4:	6023      	str	r3, [r4, #0]
  35d2d6:	2372      	movs	r3, #114
  35d2d8:	54e2      	strb	r2, [r4, r3]
  35d2da:	230e      	movs	r3, #14
  35d2dc:	9300      	str	r3, [sp, #0]
  35d2de:	2202      	movs	r2, #2
  35d2e0:	2312      	movs	r3, #18
  35d2e2:	9301      	str	r3, [sp, #4]
  35d2e4:	f7ff fd12 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d2e8:	b003      	add	sp, #12
  35d2ea:	1c20      	adds	r0, r4, #0
  35d2ec:	bd30      	pop	{r4, r5, pc}
  35d2ee:	46c0      	nop			(mov r8, r8)
  35d2f0:	003168c8 	.word	0x003168c8
  35d2f4:	fff4fed8 	.word	0xfff4fed8
  35d2f8:	00002b58 	.word	0x00002b58
