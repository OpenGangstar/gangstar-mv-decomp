/* _ZN10MenuWidget4ShowEv
 * MenuWidget::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56111
 * Address: 0x00362271  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuWidget
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56111
 * Status: analysis listing
 */

00362270 <_ZN10MenuWidget4ShowEv>:
  362270:	b510      	push	{r4, lr}
  362272:	6844      	ldr	r4, [r0, #4]
  362274:	2101      	movs	r1, #1
  362276:	1c02      	adds	r2, r0, #0
  362278:	7401      	strb	r1, [r0, #16]
  36227a:	20ab      	movs	r0, #171
  36227c:	5421      	strb	r1, [r4, r0]
  36227e:	4b05      	ldr	r3, [pc, #20]	(362294 <_ZN10MenuWidget4ShowEv+0x24>)
  362280:	6851      	ldr	r1, [r2, #4]
  362282:	6890      	ldr	r0, [r2, #8]
  362284:	4a04      	ldr	r2, [pc, #16]	(362298 <_ZN10MenuWidget4ShowEv+0x28>)
  362286:	447b      	add	r3, pc
  362288:	189a      	adds	r2, r3, r2
  36228a:	2300      	movs	r3, #0
  36228c:	f051 fa10 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  362290:	bd10      	pop	{r4, pc}
  362292:	46c0      	nop			(mov r8, r8)
  362294:	003118fe 	.word	0x003118fe
  362298:	fff50fbc 	.word	0xfff50fbc
