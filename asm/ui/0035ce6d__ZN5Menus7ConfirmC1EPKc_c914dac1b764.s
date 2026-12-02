/* _ZN5Menus7ConfirmC1EPKc
 * Menus::Confirm::Confirm(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64230
 * Address: 0x0035ce6d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64230
 * Status: analysis listing
 */

0035ce6c <_ZN5Menus7ConfirmC1EPKc>:
  35ce6c:	b530      	push	{r4, r5, lr}
  35ce6e:	b083      	sub	sp, #12
  35ce70:	4d0c      	ldr	r5, [pc, #48]	(35cea4 <_ZN5Menus7ConfirmC1EPKc+0x38>)
  35ce72:	1c04      	adds	r4, r0, #0
  35ce74:	f7ff fef2 	bl	35cc5c <_ZN5Menus6DialogC2EPKc>
  35ce78:	4b0b      	ldr	r3, [pc, #44]	(35cea8 <_ZN5Menus7ConfirmC1EPKc+0x3c>)
  35ce7a:	447d      	add	r5, pc
  35ce7c:	1c20      	adds	r0, r4, #0
  35ce7e:	58eb      	ldr	r3, [r5, r3]
  35ce80:	2500      	movs	r5, #0
  35ce82:	a901      	add	r1, sp, #4
  35ce84:	3308      	adds	r3, #8
  35ce86:	6023      	str	r3, [r4, #0]
  35ce88:	2374      	movs	r3, #116
  35ce8a:	54e5      	strb	r5, [r4, r3]
  35ce8c:	305c      	adds	r0, #92
  35ce8e:	2315      	movs	r3, #21
  35ce90:	2201      	movs	r2, #1
  35ce92:	9301      	str	r3, [sp, #4]
  35ce94:	f7ff ff3a 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35ce98:	2375      	movs	r3, #117
  35ce9a:	b003      	add	sp, #12
  35ce9c:	54e5      	strb	r5, [r4, r3]
  35ce9e:	1c20      	adds	r0, r4, #0
  35cea0:	bd30      	pop	{r4, r5, pc}
  35cea2:	46c0      	nop			(mov r8, r8)
  35cea4:	00316d0a 	.word	0x00316d0a
  35cea8:	00002074 	.word	0x00002074
