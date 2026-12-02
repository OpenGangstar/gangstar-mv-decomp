/* _ZN5Menus6SplashC2Ev
 * Menus::Splash::Splash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56228
 * Address: 0x0035ce31  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56228
 * Status: analysis listing
 */

0035ce30 <_ZN5Menus6SplashC2Ev>:
  35ce30:	b530      	push	{r4, r5, lr}
  35ce32:	4c0b      	ldr	r4, [pc, #44]	(35ce60 <_ZN5Menus6SplashC2Ev+0x30>)
  35ce34:	490b      	ldr	r1, [pc, #44]	(35ce64 <_ZN5Menus6SplashC2Ev+0x34>)
  35ce36:	b083      	sub	sp, #12
  35ce38:	447c      	add	r4, pc
  35ce3a:	1861      	adds	r1, r4, r1
  35ce3c:	1c05      	adds	r5, r0, #0
  35ce3e:	f7ff fee5 	bl	35cc0c <_ZN9MenuStateC2EPKc>
  35ce42:	4b09      	ldr	r3, [pc, #36]	(35ce68 <_ZN5Menus6SplashC2Ev+0x38>)
  35ce44:	1c28      	adds	r0, r5, #0
  35ce46:	a901      	add	r1, sp, #4
  35ce48:	58e3      	ldr	r3, [r4, r3]
  35ce4a:	305c      	adds	r0, #92
  35ce4c:	2201      	movs	r2, #1
  35ce4e:	3308      	adds	r3, #8
  35ce50:	602b      	str	r3, [r5, #0]
  35ce52:	2319      	movs	r3, #25
  35ce54:	9301      	str	r3, [sp, #4]
  35ce56:	f7ff ff59 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35ce5a:	b003      	add	sp, #12
  35ce5c:	1c28      	adds	r0, r5, #0
  35ce5e:	bd30      	pop	{r4, r5, pc}
  35ce60:	00316d4c 	.word	0x00316d4c
  35ce64:	fff4fef0 	.word	0xfff4fef0
  35ce68:	0000182c 	.word	0x0000182c
