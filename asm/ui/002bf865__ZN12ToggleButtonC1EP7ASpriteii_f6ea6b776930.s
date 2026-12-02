/* _ZN12ToggleButtonC1EP7ASpriteii
 * ToggleButton::ToggleButton(ASprite*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54991
 * Address: 0x002bf865  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54991
 * Status: analysis listing
 */

002bf864 <_ZN12ToggleButtonC1EP7ASpriteii>:
  2bf864:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bf866:	1c1f      	adds	r7, r3, #0
  2bf868:	2600      	movs	r6, #0
  2bf86a:	b083      	sub	sp, #12
  2bf86c:	230a      	movs	r3, #10
  2bf86e:	4d0c      	ldr	r5, [pc, #48]	(2bf8a0 <_ZN12ToggleButtonC1EP7ASpriteii+0x3c>)
  2bf870:	1c04      	adds	r4, r0, #0
  2bf872:	9600      	str	r6, [sp, #0]
  2bf874:	f000 f9f8 	bl	2bfc68 <_ZN13VirtualButtonC2EP7ASpriteiN9EvVButton10ButtonType4TypeEb>
  2bf878:	4b0a      	ldr	r3, [pc, #40]	(2bf8a4 <_ZN12ToggleButtonC1EP7ASpriteii+0x40>)
  2bf87a:	447d      	add	r5, pc
  2bf87c:	b003      	add	sp, #12
  2bf87e:	58eb      	ldr	r3, [r5, r3]
  2bf880:	65e7      	str	r7, [r4, #92]
  2bf882:	1c20      	adds	r0, r4, #0
  2bf884:	1c1a      	adds	r2, r3, #0
  2bf886:	3208      	adds	r2, #8
  2bf888:	6022      	str	r2, [r4, #0]
  2bf88a:	3370      	adds	r3, #112
  2bf88c:	324c      	adds	r2, #76
  2bf88e:	6062      	str	r2, [r4, #4]
  2bf890:	60a3      	str	r3, [r4, #8]
  2bf892:	2201      	movs	r2, #1
  2bf894:	2360      	movs	r3, #96
  2bf896:	54e2      	strb	r2, [r4, r3]
  2bf898:	2361      	movs	r3, #97
  2bf89a:	54e6      	strb	r6, [r4, r3]
  2bf89c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bf89e:	46c0      	nop			(mov r8, r8)
  2bf8a0:	003b430a 	.word	0x003b430a
  2bf8a4:	00001404 	.word	0x00001404
