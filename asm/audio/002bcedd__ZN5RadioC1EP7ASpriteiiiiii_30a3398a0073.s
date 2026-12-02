/* _ZN5RadioC1EP7ASpriteiiiiii
 * Radio::Radio(ASprite*, int, int, int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52360
 * Address: 0x002bcedd  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:Radio
 * Source file candidate: Radio.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52360
 * Status: analysis listing
 */

002bcedc <_ZN5RadioC1EP7ASpriteiiiiii>:
  2bcedc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bcede:	4d14      	ldr	r5, [pc, #80]	(2bcf30 <_ZN5RadioC1EP7ASpriteiiiiii+0x54>)
  2bcee0:	1c04      	adds	r4, r0, #0
  2bcee2:	1c0e      	adds	r6, r1, #0
  2bcee4:	1c1f      	adds	r7, r3, #0
  2bcee6:	f002 f813 	bl	2bef10 <_ZN11SwipeButtonC2EP7ASpritei>
  2bceea:	4b12      	ldr	r3, [pc, #72]	(2bcf34 <_ZN5RadioC1EP7ASpriteiiiiii+0x58>)
  2bceec:	447d      	add	r5, pc
  2bceee:	4912      	ldr	r1, [pc, #72]	(2bcf38 <_ZN5RadioC1EP7ASpriteiiiiii+0x5c>)
  2bcef0:	58eb      	ldr	r3, [r5, r3]
  2bcef2:	202c      	movs	r0, #44
  2bcef4:	1869      	adds	r1, r5, r1
  2bcef6:	1c1a      	adds	r2, r3, #0
  2bcef8:	3208      	adds	r2, #8
  2bcefa:	6022      	str	r2, [r4, #0]
  2bcefc:	3370      	adds	r3, #112
  2bcefe:	324c      	adds	r2, #76
  2bcf00:	6062      	str	r2, [r4, #4]
  2bcf02:	60a3      	str	r3, [r4, #8]
  2bcf04:	2214      	movs	r2, #20
  2bcf06:	2301      	movs	r3, #1
  2bcf08:	f7c4 fb0a 	bl	281520 <_Z11CustomAllocjPKcii>
  2bcf0c:	1c05      	adds	r5, r0, #0
  2bcf0e:	f0a6 f897 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bcf12:	9b06      	ldr	r3, [sp, #24]
  2bcf14:	65e5      	str	r5, [r4, #92]
  2bcf16:	6627      	str	r7, [r4, #96]
  2bcf18:	6663      	str	r3, [r4, #100]
  2bcf1a:	9b07      	ldr	r3, [sp, #28]
  2bcf1c:	1c20      	adds	r0, r4, #0
  2bcf1e:	66a3      	str	r3, [r4, #104]
  2bcf20:	9b08      	ldr	r3, [sp, #32]
  2bcf22:	66e3      	str	r3, [r4, #108]
  2bcf24:	9b09      	ldr	r3, [sp, #36]
  2bcf26:	6723      	str	r3, [r4, #112]
  2bcf28:	2300      	movs	r3, #0
  2bcf2a:	6763      	str	r3, [r4, #116]
  2bcf2c:	62ae      	str	r6, [r5, #40]
  2bcf2e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bcf30:	003b6c98 	.word	0x003b6c98
  2bcf34:	00002f28 	.word	0x00002f28
  2bcf38:	fff45fb0 	.word	0xfff45fb0
