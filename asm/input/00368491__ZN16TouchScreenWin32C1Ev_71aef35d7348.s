/* _ZN16TouchScreenWin32C1Ev
 * TouchScreenWin32::TouchScreenWin32()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64670
 * Address: 0x00368491  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenWin32
 * Source file candidate: TouchScreenWin32.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64670
 * Status: analysis listing
 */

00368490 <_ZN16TouchScreenWin32C1Ev>:
  368490:	b570      	push	{r4, r5, r6, lr}
  368492:	4d0b      	ldr	r5, [pc, #44]	(3684c0 <_ZN16TouchScreenWin32C1Ev+0x30>)
  368494:	1c04      	adds	r4, r0, #0
  368496:	f7fe fdc7 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  36849a:	4b0a      	ldr	r3, [pc, #40]	(3684c4 <_ZN16TouchScreenWin32C1Ev+0x34>)
  36849c:	447d      	add	r5, pc
  36849e:	22ec      	movs	r2, #236
  3684a0:	58eb      	ldr	r3, [r5, r3]
  3684a2:	0052      	lsls	r2, r2, #1
  3684a4:	1c20      	adds	r0, r4, #0
  3684a6:	1c19      	adds	r1, r3, #0
  3684a8:	336c      	adds	r3, #108
  3684aa:	50a3      	str	r3, [r4, r2]
  3684ac:	4b06      	ldr	r3, [pc, #24]	(3684c8 <_ZN16TouchScreenWin32C1Ev+0x38>)
  3684ae:	3108      	adds	r1, #8
  3684b0:	6021      	str	r1, [r4, #0]
  3684b2:	58eb      	ldr	r3, [r5, r3]
  3684b4:	2200      	movs	r2, #0
  3684b6:	601c      	str	r4, [r3, #0]
  3684b8:	23ea      	movs	r3, #234
  3684ba:	005b      	lsls	r3, r3, #1
  3684bc:	50e2      	str	r2, [r4, r3]
  3684be:	bd70      	pop	{r4, r5, r6, pc}
  3684c0:	0030b6e8 	.word	0x0030b6e8
  3684c4:	00001950 	.word	0x00001950
  3684c8:	00000554 	.word	0x00000554
