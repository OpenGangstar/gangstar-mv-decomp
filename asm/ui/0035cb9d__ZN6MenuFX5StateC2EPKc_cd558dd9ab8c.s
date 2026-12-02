/* _ZN6MenuFX5StateC2EPKc
 * MenuFX::State::State(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49830
 * Address: 0x0035cb9d  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49830
 * Status: analysis listing
 */

0035cb9c <_ZN6MenuFX5StateC2EPKc>:
  35cb9c:	b570      	push	{r4, r5, r6, lr}
  35cb9e:	4b0d      	ldr	r3, [pc, #52]	(35cbd4 <_ZN6MenuFX5StateC2EPKc+0x38>)
  35cba0:	4a0d      	ldr	r2, [pc, #52]	(35cbd8 <_ZN6MenuFX5StateC2EPKc+0x3c>)
  35cba2:	2500      	movs	r5, #0
  35cba4:	447b      	add	r3, pc
  35cba6:	589a      	ldr	r2, [r3, r2]
  35cba8:	1c04      	adds	r4, r0, #0
  35cbaa:	6485      	str	r5, [r0, #72]
  35cbac:	3208      	adds	r2, #8
  35cbae:	6002      	str	r2, [r0, #0]
  35cbb0:	64c5      	str	r5, [r0, #76]
  35cbb2:	6505      	str	r5, [r0, #80]
  35cbb4:	6545      	str	r5, [r0, #84]
  35cbb6:	3008      	adds	r0, #8
  35cbb8:	f721 ef22 	blx	27ea00 <_stack+0x1fea00>
  35cbbc:	1c20      	adds	r0, r4, #0
  35cbbe:	3048      	adds	r0, #72
  35cbc0:	f7ff ffda 	bl	35cb78 <_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_.clone.0>
  35cbc4:	1c20      	adds	r0, r4, #0
  35cbc6:	3050      	adds	r0, #80
  35cbc8:	f7ff ffd6 	bl	35cb78 <_ZN7gameswf8weak_ptrINS_9characterEEaSEPS1_.clone.0>
  35cbcc:	65a5      	str	r5, [r4, #88]
  35cbce:	1c20      	adds	r0, r4, #0
  35cbd0:	bd70      	pop	{r4, r5, r6, pc}
  35cbd2:	46c0      	nop			(mov r8, r8)
  35cbd4:	00316fe0 	.word	0x00316fe0
  35cbd8:	00001118 	.word	0x00001118
