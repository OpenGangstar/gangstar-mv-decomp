/* _ZN16TouchScreenWin32D2Ev
 * TouchScreenWin32::~TouchScreenWin32()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51245
 * Address: 0x00368461  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenWin32
 * Source file candidate: TouchScreenWin32.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51245
 * Status: analysis listing
 */

00368460 <_ZN16TouchScreenWin32D2Ev>:
  368460:	b510      	push	{r4, lr}
  368462:	4b08      	ldr	r3, [pc, #32]	(368484 <_ZN16TouchScreenWin32D2Ev+0x24>)
  368464:	4a08      	ldr	r2, [pc, #32]	(368488 <_ZN16TouchScreenWin32D2Ev+0x28>)
  368466:	4909      	ldr	r1, [pc, #36]	(36848c <_ZN16TouchScreenWin32D2Ev+0x2c>)
  368468:	447b      	add	r3, pc
  36846a:	589a      	ldr	r2, [r3, r2]
  36846c:	5859      	ldr	r1, [r3, r1]
  36846e:	1c04      	adds	r4, r0, #0
  368470:	3208      	adds	r2, #8
  368472:	6002      	str	r2, [r0, #0]
  368474:	22ec      	movs	r2, #236
  368476:	0052      	lsls	r2, r2, #1
  368478:	3108      	adds	r1, #8
  36847a:	5081      	str	r1, [r0, r2]
  36847c:	f7fe ff10 	bl	3672a0 <_ZN15TouchScreenBaseD2Ev>
  368480:	1c20      	adds	r0, r4, #0
  368482:	bd10      	pop	{r4, pc}
  368484:	0030b71c 	.word	0x0030b71c
  368488:	00001950 	.word	0x00001950
  36848c:	00001c70 	.word	0x00001c70
