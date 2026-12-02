/* _ZN5Menus7ConfirmC2EPKc
 * Menus::Confirm::Confirm(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49227
 * Address: 0x0035cead  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49227
 * Status: analysis listing
 */

0035ceac <_ZN5Menus7ConfirmC2EPKc>:
  35ceac:	b530      	push	{r4, r5, lr}
  35ceae:	b083      	sub	sp, #12
  35ceb0:	4d0c      	ldr	r5, [pc, #48]	(35cee4 <_ZN5Menus7ConfirmC2EPKc+0x38>)
  35ceb2:	1c04      	adds	r4, r0, #0
  35ceb4:	f7ff fed2 	bl	35cc5c <_ZN5Menus6DialogC2EPKc>
  35ceb8:	4b0b      	ldr	r3, [pc, #44]	(35cee8 <_ZN5Menus7ConfirmC2EPKc+0x3c>)
  35ceba:	447d      	add	r5, pc
  35cebc:	1c20      	adds	r0, r4, #0
  35cebe:	58eb      	ldr	r3, [r5, r3]
  35cec0:	2500      	movs	r5, #0
  35cec2:	a901      	add	r1, sp, #4
  35cec4:	3308      	adds	r3, #8
  35cec6:	6023      	str	r3, [r4, #0]
  35cec8:	2374      	movs	r3, #116
  35ceca:	54e5      	strb	r5, [r4, r3]
  35cecc:	305c      	adds	r0, #92
  35cece:	2315      	movs	r3, #21
  35ced0:	2201      	movs	r2, #1
  35ced2:	9301      	str	r3, [sp, #4]
  35ced4:	f7ff ff1a 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35ced8:	2375      	movs	r3, #117
  35ceda:	b003      	add	sp, #12
  35cedc:	54e5      	strb	r5, [r4, r3]
  35cede:	1c20      	adds	r0, r4, #0
  35cee0:	bd30      	pop	{r4, r5, pc}
  35cee2:	46c0      	nop			(mov r8, r8)
  35cee4:	00316cca 	.word	0x00316cca
  35cee8:	00002074 	.word	0x00002074
