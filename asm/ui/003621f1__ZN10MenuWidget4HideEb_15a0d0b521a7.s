/* _ZN10MenuWidget4HideEb
 * MenuWidget::Hide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63970
 * Address: 0x003621f1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63970
 * Status: analysis listing
 */

003621f0 <_ZN10MenuWidget4HideEb>:
  3621f0:	b510      	push	{r4, lr}
  3621f2:	4b0b      	ldr	r3, [pc, #44]	(362220 <_ZN10MenuWidget4HideEb+0x30>)
  3621f4:	2200      	movs	r2, #0
  3621f6:	1c04      	adds	r4, r0, #0
  3621f8:	447b      	add	r3, pc
  3621fa:	7402      	strb	r2, [r0, #16]
  3621fc:	2900      	cmp	r1, #0
  3621fe:	d103      	bne.n	362208 <_ZN10MenuWidget4HideEb+0x18>
  362200:	6861      	ldr	r1, [r4, #4]
  362202:	23ab      	movs	r3, #171
  362204:	54ca      	strb	r2, [r1, r3]
  362206:	bd10      	pop	{r4, pc}
  362208:	4a06      	ldr	r2, [pc, #24]	(362224 <_ZN10MenuWidget4HideEb+0x34>)
  36220a:	6880      	ldr	r0, [r0, #8]
  36220c:	6861      	ldr	r1, [r4, #4]
  36220e:	189a      	adds	r2, r3, r2
  362210:	2300      	movs	r3, #0
  362212:	f051 fa4d 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  362216:	2800      	cmp	r0, #0
  362218:	d1f5      	bne.n	362206 <_ZN10MenuWidget4HideEb+0x16>
  36221a:	7c22      	ldrb	r2, [r4, #16]
  36221c:	e7f0      	b.n	362200 <_ZN10MenuWidget4HideEb+0x10>
  36221e:	46c0      	nop			(mov r8, r8)
  362220:	0031198c 	.word	0x0031198c
  362224:	fff50fb4 	.word	0xfff50fb4
