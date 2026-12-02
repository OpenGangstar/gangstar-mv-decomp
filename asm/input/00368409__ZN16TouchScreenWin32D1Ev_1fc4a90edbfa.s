/* _ZN16TouchScreenWin32D1Ev
 * TouchScreenWin32::~TouchScreenWin32()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49895
 * Address: 0x00368409  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenWin32
 * Source file candidate: TouchScreenWin32.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49895
 * Status: analysis listing
 */

00368408 <_ZN16TouchScreenWin32D1Ev>:
  368408:	b510      	push	{r4, lr}
  36840a:	4b08      	ldr	r3, [pc, #32]	(36842c <_ZN16TouchScreenWin32D1Ev+0x24>)
  36840c:	4a08      	ldr	r2, [pc, #32]	(368430 <_ZN16TouchScreenWin32D1Ev+0x28>)
  36840e:	4909      	ldr	r1, [pc, #36]	(368434 <_ZN16TouchScreenWin32D1Ev+0x2c>)
  368410:	447b      	add	r3, pc
  368412:	589a      	ldr	r2, [r3, r2]
  368414:	5859      	ldr	r1, [r3, r1]
  368416:	1c04      	adds	r4, r0, #0
  368418:	3208      	adds	r2, #8
  36841a:	6002      	str	r2, [r0, #0]
  36841c:	22ec      	movs	r2, #236
  36841e:	0052      	lsls	r2, r2, #1
  368420:	3108      	adds	r1, #8
  368422:	5081      	str	r1, [r0, r2]
  368424:	f7fe ff3c 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  368428:	1c20      	adds	r0, r4, #0
  36842a:	bd10      	pop	{r4, pc}
  36842c:	0030b774 	.word	0x0030b774
  368430:	00001950 	.word	0x00001950
  368434:	00001c70 	.word	0x00001c70
