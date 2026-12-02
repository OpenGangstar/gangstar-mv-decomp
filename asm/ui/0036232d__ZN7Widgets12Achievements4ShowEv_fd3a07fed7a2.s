/* _ZN7Widgets12Achievements4ShowEv
 * Widgets::Achievements::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47912
 * Address: 0x0036232d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47912
 * Status: analysis listing
 */

0036232c <_ZN7Widgets12Achievements4ShowEv>:
  36232c:	b570      	push	{r4, r5, r6, lr}
  36232e:	1c04      	adds	r4, r0, #0
  362330:	258c      	movs	r5, #140
  362332:	f7ff ff9d 	bl	362270 <_ZN10MenuWidget4ShowEv>
  362336:	5963      	ldr	r3, [r4, r5]
  362338:	1c20      	adds	r0, r4, #0
  36233a:	6163      	str	r3, [r4, #20]
  36233c:	6823      	ldr	r3, [r4, #0]
  36233e:	699b      	ldr	r3, [r3, #24]
  362340:	4798      	blx	r3
  362342:	5963      	ldr	r3, [r4, r5]
  362344:	2100      	movs	r1, #0
  362346:	2b00      	cmp	r3, #0
  362348:	d004      	beq.n	362354 <_ZN7Widgets12Achievements4ShowEv+0x28>
  36234a:	6960      	ldr	r0, [r4, #20]
  36234c:	1c99      	adds	r1, r3, #2
  36234e:	3001      	adds	r0, #1
  362350:	f71c ecee 	blx	27ed30 <_stack+0x1fed30>
  362354:	6161      	str	r1, [r4, #20]
  362356:	68a0      	ldr	r0, [r4, #8]
  362358:	6aa1      	ldr	r1, [r4, #40]
  36235a:	2200      	movs	r2, #0
  36235c:	2301      	movs	r3, #1
  36235e:	f04e fb55 	bl	3b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>
  362362:	bd70      	pop	{r4, r5, r6, pc}
