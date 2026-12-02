/* _ZN7Widgets8Tutorial4ShowEv
 * Widgets::Tutorial::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66821
 * Address: 0x00362571  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66821
 * Status: analysis listing
 */

00362570 <_ZN7Widgets8Tutorial4ShowEv>:
  362570:	b570      	push	{r4, r5, r6, lr}
  362572:	4d0a      	ldr	r5, [pc, #40]	(36259c <_ZN7Widgets8Tutorial4ShowEv+0x2c>)
  362574:	1c04      	adds	r4, r0, #0
  362576:	f7ff fe7b 	bl	362270 <_ZN10MenuWidget4ShowEv>
  36257a:	4a09      	ldr	r2, [pc, #36]	(3625a0 <_ZN7Widgets8Tutorial4ShowEv+0x30>)
  36257c:	447d      	add	r5, pc
  36257e:	68a0      	ldr	r0, [r4, #8]
  362580:	18aa      	adds	r2, r5, r2
  362582:	6861      	ldr	r1, [r4, #4]
  362584:	2300      	movs	r3, #0
  362586:	f051 f893 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  36258a:	2300      	movs	r3, #0
  36258c:	2224      	movs	r2, #36
  36258e:	54a3      	strb	r3, [r4, r2]
  362590:	2201      	movs	r2, #1
  362592:	4252      	negs	r2, r2
  362594:	6162      	str	r2, [r4, #20]
  362596:	61a3      	str	r3, [r4, #24]
  362598:	61e3      	str	r3, [r4, #28]
  36259a:	bd70      	pop	{r4, r5, r6, pc}
  36259c:	00311608 	.word	0x00311608
  3625a0:	fff50fbc 	.word	0xfff50fbc
