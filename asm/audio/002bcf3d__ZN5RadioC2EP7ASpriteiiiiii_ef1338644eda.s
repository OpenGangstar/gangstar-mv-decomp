/* _ZN5RadioC2EP7ASpriteiiiiii
 * Radio::Radio(ASprite*, int, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65460
 * Address: 0x002bcf3d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65460
 * Status: analysis listing
 */

002bcf3c <_ZN5RadioC2EP7ASpriteiiiiii>:
  2bcf3c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bcf3e:	4d14      	ldr	r5, [pc, #80]	(2bcf90 <_ZN5RadioC2EP7ASpriteiiiiii+0x54>)
  2bcf40:	1c04      	adds	r4, r0, #0
  2bcf42:	1c0e      	adds	r6, r1, #0
  2bcf44:	1c1f      	adds	r7, r3, #0
  2bcf46:	f001 ffe3 	bl	2bef10 <_ZN11SwipeButtonC2EP7ASpritei>
  2bcf4a:	4b12      	ldr	r3, [pc, #72]	(2bcf94 <_ZN5RadioC2EP7ASpriteiiiiii+0x58>)
  2bcf4c:	447d      	add	r5, pc
  2bcf4e:	4912      	ldr	r1, [pc, #72]	(2bcf98 <_ZN5RadioC2EP7ASpriteiiiiii+0x5c>)
  2bcf50:	58eb      	ldr	r3, [r5, r3]
  2bcf52:	202c      	movs	r0, #44
  2bcf54:	1869      	adds	r1, r5, r1
  2bcf56:	1c1a      	adds	r2, r3, #0
  2bcf58:	3208      	adds	r2, #8
  2bcf5a:	6022      	str	r2, [r4, #0]
  2bcf5c:	3370      	adds	r3, #112
  2bcf5e:	324c      	adds	r2, #76
  2bcf60:	6062      	str	r2, [r4, #4]
  2bcf62:	60a3      	str	r3, [r4, #8]
  2bcf64:	2214      	movs	r2, #20
  2bcf66:	2301      	movs	r3, #1
  2bcf68:	f7c4 fada 	bl	281520 <_Z11CustomAllocjPKcii>
  2bcf6c:	1c05      	adds	r5, r0, #0
  2bcf6e:	f0a6 f867 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bcf72:	9b06      	ldr	r3, [sp, #24]
  2bcf74:	65e5      	str	r5, [r4, #92]
  2bcf76:	6627      	str	r7, [r4, #96]
  2bcf78:	6663      	str	r3, [r4, #100]
  2bcf7a:	9b07      	ldr	r3, [sp, #28]
  2bcf7c:	1c20      	adds	r0, r4, #0
  2bcf7e:	66a3      	str	r3, [r4, #104]
  2bcf80:	9b08      	ldr	r3, [sp, #32]
  2bcf82:	66e3      	str	r3, [r4, #108]
  2bcf84:	9b09      	ldr	r3, [sp, #36]
  2bcf86:	6723      	str	r3, [r4, #112]
  2bcf88:	2300      	movs	r3, #0
  2bcf8a:	6763      	str	r3, [r4, #116]
  2bcf8c:	62ae      	str	r6, [r5, #40]
  2bcf8e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bcf90:	003b6c38 	.word	0x003b6c38
  2bcf94:	00002f28 	.word	0x00002f28
  2bcf98:	fff45fb0 	.word	0xfff45fb0
