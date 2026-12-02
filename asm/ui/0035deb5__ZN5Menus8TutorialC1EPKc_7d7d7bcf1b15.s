/* _ZN5Menus8TutorialC1EPKc
 * Menus::Tutorial::Tutorial(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56487
 * Address: 0x0035deb5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56487
 * Status: analysis listing
 */

0035deb4 <_ZN5Menus8TutorialC1EPKc>:
  35deb4:	b530      	push	{r4, r5, lr}
  35deb6:	b083      	sub	sp, #12
  35deb8:	4d09      	ldr	r5, [pc, #36]	(35dee0 <_ZN5Menus8TutorialC1EPKc+0x2c>)
  35deba:	1c04      	adds	r4, r0, #0
  35debc:	f7fe fea6 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35dec0:	4b08      	ldr	r3, [pc, #32]	(35dee4 <_ZN5Menus8TutorialC1EPKc+0x30>)
  35dec2:	447d      	add	r5, pc
  35dec4:	1c20      	adds	r0, r4, #0
  35dec6:	58eb      	ldr	r3, [r5, r3]
  35dec8:	a901      	add	r1, sp, #4
  35deca:	305c      	adds	r0, #92
  35decc:	3308      	adds	r3, #8
  35dece:	6023      	str	r3, [r4, #0]
  35ded0:	2201      	movs	r2, #1
  35ded2:	2317      	movs	r3, #23
  35ded4:	9301      	str	r3, [sp, #4]
  35ded6:	f7fe ff19 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35deda:	b003      	add	sp, #12
  35dedc:	1c20      	adds	r0, r4, #0
  35dede:	bd30      	pop	{r4, r5, pc}
  35dee0:	00315cc2 	.word	0x00315cc2
  35dee4:	000021c0 	.word	0x000021c0
