/* _ZN10MenuWidget7DisableEv
 * MenuWidget::Disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69385
 * Address: 0x00362a91  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69385
 * Status: analysis listing
 */

00362a90 <_ZN10MenuWidget7DisableEv>:
  362a90:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  362a92:	4b12      	ldr	r3, [pc, #72]	(362adc <_ZN10MenuWidget7DisableEv+0x4c>)
  362a94:	4a12      	ldr	r2, [pc, #72]	(362ae0 <_ZN10MenuWidget7DisableEv+0x50>)
  362a96:	1c06      	adds	r6, r0, #0
  362a98:	447b      	add	r3, pc
  362a9a:	189a      	adds	r2, r3, r2
  362a9c:	6880      	ldr	r0, [r0, #8]
  362a9e:	6871      	ldr	r1, [r6, #4]
  362aa0:	2302      	movs	r3, #2
  362aa2:	f04e fcf7 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  362aa6:	1c05      	adds	r5, r0, #0
  362aa8:	6840      	ldr	r0, [r0, #4]
  362aaa:	2800      	cmp	r0, #0
  362aac:	dd13      	ble.n	362ad6 <_ZN10MenuWidget7DisableEv+0x46>
  362aae:	2400      	movs	r4, #0
  362ab0:	27ab      	movs	r7, #171
  362ab2:	e002      	b.n	362aba <_ZN10MenuWidget7DisableEv+0x2a>
  362ab4:	3401      	adds	r4, #1
  362ab6:	4284      	cmp	r4, r0
  362ab8:	da0d      	bge.n	362ad6 <_ZN10MenuWidget7DisableEv+0x46>
  362aba:	682b      	ldr	r3, [r5, #0]
  362abc:	00a2      	lsls	r2, r4, #2
  362abe:	58d1      	ldr	r1, [r2, r3]
  362ac0:	5dcb      	ldrb	r3, [r1, r7]
  362ac2:	2b00      	cmp	r3, #0
  362ac4:	d0f6      	beq.n	362ab4 <_ZN10MenuWidget7DisableEv+0x24>
  362ac6:	68b0      	ldr	r0, [r6, #8]
  362ac8:	2200      	movs	r2, #0
  362aca:	f050 fdf7 	bl	3b36bc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb>
  362ace:	6868      	ldr	r0, [r5, #4]
  362ad0:	3401      	adds	r4, #1
  362ad2:	4284      	cmp	r4, r0
  362ad4:	dbf1      	blt.n	362aba <_ZN10MenuWidget7DisableEv+0x2a>
  362ad6:	2300      	movs	r3, #0
  362ad8:	7473      	strb	r3, [r6, #17]
  362ada:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  362adc:	003110ec 	.word	0x003110ec
  362ae0:	fff4feec 	.word	0xfff4feec
