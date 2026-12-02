/* _ZN16TouchScreenWin32C2Ev
 * TouchScreenWin32::TouchScreenWin32()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59687
 * Address: 0x003684cd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenWin32
 * Source file candidate: TouchScreenWin32.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59687
 * Status: analysis listing
 */

003684cc <_ZN16TouchScreenWin32C2Ev>:
  3684cc:	b570      	push	{r4, r5, r6, lr}
  3684ce:	4d0b      	ldr	r5, [pc, #44]	(3684fc <_ZN16TouchScreenWin32C2Ev+0x30>)
  3684d0:	1c04      	adds	r4, r0, #0
  3684d2:	f7fe fda9 	bl	367028 <_ZN15TouchScreenBaseC2Ev>
  3684d6:	4b0a      	ldr	r3, [pc, #40]	(368500 <_ZN16TouchScreenWin32C2Ev+0x34>)
  3684d8:	447d      	add	r5, pc
  3684da:	22ec      	movs	r2, #236
  3684dc:	58eb      	ldr	r3, [r5, r3]
  3684de:	0052      	lsls	r2, r2, #1
  3684e0:	1c20      	adds	r0, r4, #0
  3684e2:	1c19      	adds	r1, r3, #0
  3684e4:	336c      	adds	r3, #108
  3684e6:	50a3      	str	r3, [r4, r2]
  3684e8:	4b06      	ldr	r3, [pc, #24]	(368504 <_ZN16TouchScreenWin32C2Ev+0x38>)
  3684ea:	3108      	adds	r1, #8
  3684ec:	6021      	str	r1, [r4, #0]
  3684ee:	58eb      	ldr	r3, [r5, r3]
  3684f0:	2200      	movs	r2, #0
  3684f2:	601c      	str	r4, [r3, #0]
  3684f4:	23ea      	movs	r3, #234
  3684f6:	005b      	lsls	r3, r3, #1
  3684f8:	50e2      	str	r2, [r4, r3]
  3684fa:	bd70      	pop	{r4, r5, r6, pc}
  3684fc:	0030b6ac 	.word	0x0030b6ac
  368500:	00001950 	.word	0x00001950
  368504:	00000554 	.word	0x00000554
