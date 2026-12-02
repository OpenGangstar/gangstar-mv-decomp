/* _ZN20AccelerometerAndroidC1Ev
 * AccelerometerAndroid::AccelerometerAndroid()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65577
 * Address: 0x0036858d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerAndroid
 * Source file candidate: AccelerometerAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65577
 * Status: analysis listing
 */

0036858c <_ZN20AccelerometerAndroidC1Ev>:
  36858c:	b570      	push	{r4, r5, r6, lr}
  36858e:	4c05      	ldr	r4, [pc, #20]	(3685a4 <_ZN20AccelerometerAndroidC1Ev+0x18>)
  368590:	1c05      	adds	r5, r0, #0
  368592:	f000 fa21 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  368596:	4b04      	ldr	r3, [pc, #16]	(3685a8 <_ZN20AccelerometerAndroidC1Ev+0x1c>)
  368598:	447c      	add	r4, pc
  36859a:	1c28      	adds	r0, r5, #0
  36859c:	58e3      	ldr	r3, [r4, r3]
  36859e:	3308      	adds	r3, #8
  3685a0:	602b      	str	r3, [r5, #0]
  3685a2:	bd70      	pop	{r4, r5, r6, pc}
  3685a4:	0030b5ec 	.word	0x0030b5ec
  3685a8:	000033d4 	.word	0x000033d4
