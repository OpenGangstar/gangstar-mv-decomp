/* _ZN7Widgets5Money18UpdateLocalizationEv
 * Widgets::Money::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47775
 * Address: 0x00360f59  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47775
 * Status: analysis listing
 */

00360f58 <_ZN7Widgets5Money18UpdateLocalizationEv>:
  360f58:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  360f5a:	1c05      	adds	r5, r0, #0
  360f5c:	f7fd f866 	bl	35e02c <_ZN10MenuWidget18UpdateLocalizationEv>
  360f60:	f721 fa52 	bl	282408 <_ZN11Application11GetInstanceEv>
  360f64:	4b11      	ldr	r3, [pc, #68]	(360fac <_ZN7Widgets5Money18UpdateLocalizationEv+0x54>)
  360f66:	4912      	ldr	r1, [pc, #72]	(360fb0 <_ZN7Widgets5Money18UpdateLocalizationEv+0x58>)
  360f68:	68af      	ldr	r7, [r5, #8]
  360f6a:	58c6      	ldr	r6, [r0, r3]
  360f6c:	4c11      	ldr	r4, [pc, #68]	(360fb4 <_ZN7Widgets5Money18UpdateLocalizationEv+0x5c>)
  360f6e:	1c30      	adds	r0, r6, #0
  360f70:	f005 fcfe 	bl	366970 <_ZNK13StringManager9getStringEi>
  360f74:	4910      	ldr	r1, [pc, #64]	(360fb8 <_ZN7Widgets5Money18UpdateLocalizationEv+0x60>)
  360f76:	447c      	add	r4, pc
  360f78:	1c02      	adds	r2, r0, #0
  360f7a:	1861      	adds	r1, r4, r1
  360f7c:	1c38      	adds	r0, r7, #0
  360f7e:	2301      	movs	r3, #1
  360f80:	f050 fd2a 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360f84:	4b0d      	ldr	r3, [pc, #52]	(360fbc <_ZN7Widgets5Money18UpdateLocalizationEv+0x64>)
  360f86:	1c30      	adds	r0, r6, #0
  360f88:	68ad      	ldr	r5, [r5, #8]
  360f8a:	58e3      	ldr	r3, [r4, r3]
  360f8c:	681a      	ldr	r2, [r3, #0]
  360f8e:	4b0c      	ldr	r3, [pc, #48]	(360fc0 <_ZN7Widgets5Money18UpdateLocalizationEv+0x68>)
  360f90:	58d1      	ldr	r1, [r2, r3]
  360f92:	2201      	movs	r2, #1
  360f94:	2301      	movs	r3, #1
  360f96:	f004 ffef 	bl	365f78 <_ZNK13StringManager12formatAmountEibb>
  360f9a:	490a      	ldr	r1, [pc, #40]	(360fc4 <_ZN7Widgets5Money18UpdateLocalizationEv+0x6c>)
  360f9c:	1c02      	adds	r2, r0, #0
  360f9e:	2301      	movs	r3, #1
  360fa0:	1c28      	adds	r0, r5, #0
  360fa2:	1861      	adds	r1, r4, r1
  360fa4:	f050 fd18 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  360fa8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  360faa:	46c0      	nop			(mov r8, r8)
  360fac:	000179e0 	.word	0x000179e0
  360fb0:	00001067 	.word	0x00001067
  360fb4:	00312c0e 	.word	0x00312c0e
  360fb8:	fff509c0 	.word	0xfff509c0
  360fbc:	00002844 	.word	0x00002844
  360fc0:	0000074c 	.word	0x0000074c
  360fc4:	fff509dc 	.word	0xfff509dc
