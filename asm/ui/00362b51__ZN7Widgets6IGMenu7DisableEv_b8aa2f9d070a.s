/* _ZN7Widgets6IGMenu7DisableEv
 * Widgets::IGMenu::Disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53815
 * Address: 0x00362b51  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53815
 * Status: analysis listing
 */

00362b50 <_ZN7Widgets6IGMenu7DisableEv>:
  362b50:	b5f0      	push	{r4, r5, r6, r7, lr}
  362b52:	b083      	sub	sp, #12
  362b54:	1c05      	adds	r5, r0, #0
  362b56:	f7ff ff9b 	bl	362a90 <_ZN10MenuWidget7DisableEv>
  362b5a:	f71f fc55 	bl	282408 <_ZN11Application11GetInstanceEv>
  362b5e:	4b0b      	ldr	r3, [pc, #44]	(362b8c <_ZN7Widgets6IGMenu7DisableEv+0x3c>)
  362b60:	4c0b      	ldr	r4, [pc, #44]	(362b90 <_ZN7Widgets6IGMenu7DisableEv+0x40>)
  362b62:	58c6      	ldr	r6, [r0, r3]
  362b64:	f7f3 f9ba 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362b68:	6c29      	ldr	r1, [r5, #64]
  362b6a:	1c07      	adds	r7, r0, #0
  362b6c:	1c30      	adds	r0, r6, #0
  362b6e:	f003 feff 	bl	366970 <_ZNK13StringManager9getStringEi>
  362b72:	4908      	ldr	r1, [pc, #32]	(362b94 <_ZN7Widgets6IGMenu7DisableEv+0x44>)
  362b74:	447c      	add	r4, pc
  362b76:	2300      	movs	r3, #0
  362b78:	1c02      	adds	r2, r0, #0
  362b7a:	9300      	str	r3, [sp, #0]
  362b7c:	1c38      	adds	r0, r7, #0
  362b7e:	1861      	adds	r1, r4, r1
  362b80:	2301      	movs	r3, #1
  362b82:	f7f2 f87b 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  362b86:	b003      	add	sp, #12
  362b88:	bdf0      	pop	{r4, r5, r6, r7, pc}
  362b8a:	46c0      	nop			(mov r8, r8)
  362b8c:	000179e0 	.word	0x000179e0
  362b90:	00311010 	.word	0x00311010
  362b94:	fff50444 	.word	0xfff50444
