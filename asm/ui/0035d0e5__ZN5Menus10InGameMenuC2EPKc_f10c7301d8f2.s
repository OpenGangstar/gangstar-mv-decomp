/* _ZN5Menus10InGameMenuC2EPKc
 * Menus::InGameMenu::InGameMenu(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54179
 * Address: 0x0035d0e5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54179
 * Status: analysis listing
 */

0035d0e4 <_ZN5Menus10InGameMenuC2EPKc>:
  35d0e4:	b530      	push	{r4, r5, lr}
  35d0e6:	b083      	sub	sp, #12
  35d0e8:	4d0a      	ldr	r5, [pc, #40]	(35d114 <_ZN5Menus10InGameMenuC2EPKc+0x30>)
  35d0ea:	1c04      	adds	r4, r0, #0
  35d0ec:	f7ff fd8e 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35d0f0:	4b09      	ldr	r3, [pc, #36]	(35d118 <_ZN5Menus10InGameMenuC2EPKc+0x34>)
  35d0f2:	447d      	add	r5, pc
  35d0f4:	1c20      	adds	r0, r4, #0
  35d0f6:	58eb      	ldr	r3, [r5, r3]
  35d0f8:	4669      	mov	r1, sp
  35d0fa:	305c      	adds	r0, #92
  35d0fc:	3308      	adds	r3, #8
  35d0fe:	6023      	str	r3, [r4, #0]
  35d100:	231d      	movs	r3, #29
  35d102:	9300      	str	r3, [sp, #0]
  35d104:	2202      	movs	r2, #2
  35d106:	2301      	movs	r3, #1
  35d108:	9301      	str	r3, [sp, #4]
  35d10a:	f7ff fdff 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d10e:	b003      	add	sp, #12
  35d110:	1c20      	adds	r0, r4, #0
  35d112:	bd30      	pop	{r4, r5, pc}
  35d114:	00316a92 	.word	0x00316a92
  35d118:	000032c4 	.word	0x000032c4
