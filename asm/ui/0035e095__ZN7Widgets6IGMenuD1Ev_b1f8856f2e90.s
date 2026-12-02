/* _ZN7Widgets6IGMenuD1Ev
 * Widgets::IGMenu::~IGMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48610
 * Address: 0x0035e095  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48610
 * Status: analysis listing
 */

0035e094 <_ZN7Widgets6IGMenuD1Ev>:
  35e094:	b510      	push	{r4, lr}
  35e096:	4b05      	ldr	r3, [pc, #20]	(35e0ac <_ZN7Widgets6IGMenuD1Ev+0x18>)
  35e098:	4a05      	ldr	r2, [pc, #20]	(35e0b0 <_ZN7Widgets6IGMenuD1Ev+0x1c>)
  35e09a:	1c04      	adds	r4, r0, #0
  35e09c:	447b      	add	r3, pc
  35e09e:	589a      	ldr	r2, [r3, r2]
  35e0a0:	3208      	adds	r2, #8
  35e0a2:	6002      	str	r2, [r0, #0]
  35e0a4:	f7ff ffa2 	bl	35dfec <_ZN10MenuWidgetD2Ev>
  35e0a8:	1c20      	adds	r0, r4, #0
  35e0aa:	bd10      	pop	{r4, pc}
  35e0ac:	00315ae8 	.word	0x00315ae8
  35e0b0:	00002e10 	.word	0x00002e10
