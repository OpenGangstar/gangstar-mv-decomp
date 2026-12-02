/* _ZN12ToggleButtonC2EP7ASpriteii
 * ToggleButton::ToggleButton(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50467
 * Address: 0x002bf8a9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50467
 * Status: analysis listing
 */

002bf8a8 <_ZN12ToggleButtonC2EP7ASpriteii>:
  2bf8a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bf8aa:	1c1f      	adds	r7, r3, #0
  2bf8ac:	2600      	movs	r6, #0
  2bf8ae:	b083      	sub	sp, #12
  2bf8b0:	230a      	movs	r3, #10
  2bf8b2:	4d0c      	ldr	r5, [pc, #48]	(2bf8e4 <_ZN12ToggleButtonC2EP7ASpriteii+0x3c>)
  2bf8b4:	1c04      	adds	r4, r0, #0
  2bf8b6:	9600      	str	r6, [sp, #0]
  2bf8b8:	f000 f9d6 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2bf8bc:	4b0a      	ldr	r3, [pc, #40]	(2bf8e8 <_ZN12ToggleButtonC2EP7ASpriteii+0x40>)
  2bf8be:	447d      	add	r5, pc
  2bf8c0:	b003      	add	sp, #12
  2bf8c2:	58eb      	ldr	r3, [r5, r3]
  2bf8c4:	65e7      	str	r7, [r4, #92]
  2bf8c6:	1c20      	adds	r0, r4, #0
  2bf8c8:	1c1a      	adds	r2, r3, #0
  2bf8ca:	3208      	adds	r2, #8
  2bf8cc:	6022      	str	r2, [r4, #0]
  2bf8ce:	3370      	adds	r3, #112
  2bf8d0:	324c      	adds	r2, #76
  2bf8d2:	6062      	str	r2, [r4, #4]
  2bf8d4:	60a3      	str	r3, [r4, #8]
  2bf8d6:	2201      	movs	r2, #1
  2bf8d8:	2360      	movs	r3, #96
  2bf8da:	54e2      	strb	r2, [r4, r3]
  2bf8dc:	2361      	movs	r3, #97
  2bf8de:	54e6      	strb	r6, [r4, r3]
  2bf8e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bf8e2:	46c0      	nop			(mov r8, r8)
  2bf8e4:	003b42c6 	.word	0x003b42c6
  2bf8e8:	00001404 	.word	0x00001404
