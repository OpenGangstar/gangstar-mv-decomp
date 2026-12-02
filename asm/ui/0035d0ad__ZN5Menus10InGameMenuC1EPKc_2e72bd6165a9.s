/* _ZN5Menus10InGameMenuC1EPKc
 * Menus::InGameMenu::InGameMenu(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58741
 * Address: 0x0035d0ad  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58741
 * Status: analysis listing
 */

0035d0ac <_ZN5Menus10InGameMenuC1EPKc>:
  35d0ac:	b530      	push	{r4, r5, lr}
  35d0ae:	b083      	sub	sp, #12
  35d0b0:	4d0a      	ldr	r5, [pc, #40]	(35d0dc <_ZN5Menus10InGameMenuC1EPKc+0x30>)
  35d0b2:	1c04      	adds	r4, r0, #0
  35d0b4:	f7ff fdaa 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35d0b8:	4b09      	ldr	r3, [pc, #36]	(35d0e0 <_ZN5Menus10InGameMenuC1EPKc+0x34>)
  35d0ba:	447d      	add	r5, pc
  35d0bc:	1c20      	adds	r0, r4, #0
  35d0be:	58eb      	ldr	r3, [r5, r3]
  35d0c0:	4669      	mov	r1, sp
  35d0c2:	305c      	adds	r0, #92
  35d0c4:	3308      	adds	r3, #8
  35d0c6:	6023      	str	r3, [r4, #0]
  35d0c8:	231d      	movs	r3, #29
  35d0ca:	9300      	str	r3, [sp, #0]
  35d0cc:	2202      	movs	r2, #2
  35d0ce:	2301      	movs	r3, #1
  35d0d0:	9301      	str	r3, [sp, #4]
  35d0d2:	f7ff fe1b 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d0d6:	b003      	add	sp, #12
  35d0d8:	1c20      	adds	r0, r4, #0
  35d0da:	bd30      	pop	{r4, r5, pc}
  35d0dc:	00316aca 	.word	0x00316aca
  35d0e0:	000032c4 	.word	0x000032c4
