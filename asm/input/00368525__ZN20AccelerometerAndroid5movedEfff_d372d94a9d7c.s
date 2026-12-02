/* _ZN20AccelerometerAndroid5movedEfff
 * AccelerometerAndroid::moved(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63707
 * Address: 0x00368525  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerAndroid
 * Source file candidate: AccelerometerAndroid.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63707
 * Status: analysis listing
 */

00368524 <_ZN20AccelerometerAndroid5movedEfff>:
  368524:	b510      	push	{r4, lr}
  368526:	2480      	movs	r4, #128
  368528:	0624      	lsls	r4, r4, #24
  36852a:	1909      	adds	r1, r1, r4
  36852c:	1912      	adds	r2, r2, r4
  36852e:	191b      	adds	r3, r3, r4
  368530:	f000 f94c 	bl	3687cc <_ZN17AccelerometerBase5movedEfff>
  368534:	bd10      	pop	{r4, pc}
