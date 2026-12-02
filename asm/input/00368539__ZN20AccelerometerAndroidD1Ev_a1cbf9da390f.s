/* _ZN20AccelerometerAndroidD1Ev
 * AccelerometerAndroid::~AccelerometerAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65367
 * Address: 0x00368539  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerAndroid
 * Source file candidate: AccelerometerAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65367
 * Status: analysis listing
 */

00368538 <_ZN20AccelerometerAndroidD1Ev>:
  368538:	b510      	push	{r4, lr}
  36853a:	4b05      	ldr	r3, [pc, #20]	(368550 <_ZN20AccelerometerAndroidD1Ev+0x18>)
  36853c:	4a05      	ldr	r2, [pc, #20]	(368554 <_ZN20AccelerometerAndroidD1Ev+0x1c>)
  36853e:	1c04      	adds	r4, r0, #0
  368540:	447b      	add	r3, pc
  368542:	589a      	ldr	r2, [r3, r2]
  368544:	3208      	adds	r2, #8
  368546:	6002      	str	r2, [r0, #0]
  368548:	f000 f84c 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  36854c:	1c20      	adds	r0, r4, #0
  36854e:	bd10      	pop	{r4, pc}
  368550:	0030b644 	.word	0x0030b644
  368554:	000033d4 	.word	0x000033d4
