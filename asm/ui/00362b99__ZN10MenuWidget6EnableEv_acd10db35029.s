/* _ZN10MenuWidget6EnableEv
 * MenuWidget::Enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50257
 * Address: 0x00362b99  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50257
 * Status: analysis listing
 */

00362b98 <_ZN10MenuWidget6EnableEv>:
  362b98:	b570      	push	{r4, r5, r6, lr}
  362b9a:	4b0e      	ldr	r3, [pc, #56]	(362bd4 <_ZN10MenuWidget6EnableEv+0x3c>)
  362b9c:	4a0e      	ldr	r2, [pc, #56]	(362bd8 <_ZN10MenuWidget6EnableEv+0x40>)
  362b9e:	1c06      	adds	r6, r0, #0
  362ba0:	447b      	add	r3, pc
  362ba2:	189a      	adds	r2, r3, r2
  362ba4:	6880      	ldr	r0, [r0, #8]
  362ba6:	2301      	movs	r3, #1
  362ba8:	6871      	ldr	r1, [r6, #4]
  362baa:	f04e fc73 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  362bae:	6843      	ldr	r3, [r0, #4]
  362bb0:	1c05      	adds	r5, r0, #0
  362bb2:	2b00      	cmp	r3, #0
  362bb4:	dd0b      	ble.n	362bce <_ZN10MenuWidget6EnableEv+0x36>
  362bb6:	2400      	movs	r4, #0
  362bb8:	682b      	ldr	r3, [r5, #0]
  362bba:	00a2      	lsls	r2, r4, #2
  362bbc:	68b0      	ldr	r0, [r6, #8]
  362bbe:	58d1      	ldr	r1, [r2, r3]
  362bc0:	2201      	movs	r2, #1
  362bc2:	f050 fd7b 	bl	3b36bc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb>
  362bc6:	686b      	ldr	r3, [r5, #4]
  362bc8:	3401      	adds	r4, #1
  362bca:	429c      	cmp	r4, r3
  362bcc:	dbf4      	blt.n	362bb8 <_ZN10MenuWidget6EnableEv+0x20>
  362bce:	2301      	movs	r3, #1
  362bd0:	7473      	strb	r3, [r6, #17]
  362bd2:	bd70      	pop	{r4, r5, r6, pc}
  362bd4:	00310fe4 	.word	0x00310fe4
  362bd8:	fff4feec 	.word	0xfff4feec
