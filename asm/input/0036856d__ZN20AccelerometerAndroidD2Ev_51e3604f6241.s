/* _ZN20AccelerometerAndroidD2Ev
 * AccelerometerAndroid::~AccelerometerAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50174
 * Address: 0x0036856d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerAndroid
 * Source file candidate: AccelerometerAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50174
 * Status: analysis listing
 */

0036856c <_ZN20AccelerometerAndroidD2Ev>:
  36856c:	b510      	push	{r4, lr}
  36856e:	4b05      	ldr	r3, [pc, #20]	(368584 <_ZN20AccelerometerAndroidD2Ev+0x18>)
  368570:	4a05      	ldr	r2, [pc, #20]	(368588 <_ZN20AccelerometerAndroidD2Ev+0x1c>)
  368572:	1c04      	adds	r4, r0, #0
  368574:	447b      	add	r3, pc
  368576:	589a      	ldr	r2, [r3, r2]
  368578:	3208      	adds	r2, #8
  36857a:	6002      	str	r2, [r0, #0]
  36857c:	f000 f832 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  368580:	1c20      	adds	r0, r4, #0
  368582:	bd10      	pop	{r4, pc}
  368584:	0030b610 	.word	0x0030b610
  368588:	000033d4 	.word	0x000033d4
