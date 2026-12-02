/* _ZN8ThrowBarD2Ev
 * ThrowBar::~ThrowBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48811
 * Address: 0x002bf6c9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48811
 * Status: analysis listing
 */

002bf6c8 <_ZN8ThrowBarD2Ev>:
  2bf6c8:	b510      	push	{r4, lr}
  2bf6ca:	4b08      	ldr	r3, [pc, #32]	(2bf6ec <_ZN8ThrowBarD2Ev+0x24>)
  2bf6cc:	4a08      	ldr	r2, [pc, #32]	(2bf6f0 <_ZN8ThrowBarD2Ev+0x28>)
  2bf6ce:	1c04      	adds	r4, r0, #0
  2bf6d0:	447b      	add	r3, pc
  2bf6d2:	589a      	ldr	r2, [r3, r2]
  2bf6d4:	1c13      	adds	r3, r2, #0
  2bf6d6:	3308      	adds	r3, #8
  2bf6d8:	3270      	adds	r2, #112
  2bf6da:	6003      	str	r3, [r0, #0]
  2bf6dc:	334c      	adds	r3, #76
  2bf6de:	6043      	str	r3, [r0, #4]
  2bf6e0:	6082      	str	r2, [r0, #8]
  2bf6e2:	f7fa fd07 	bl	2ba0f4 <_ZN5GaugeD2Ev>
  2bf6e6:	1c20      	adds	r0, r4, #0
  2bf6e8:	bd10      	pop	{r4, pc}
  2bf6ea:	46c0      	nop			(mov r8, r8)
  2bf6ec:	003b44b4 	.word	0x003b44b4
  2bf6f0:	00002708 	.word	0x00002708
