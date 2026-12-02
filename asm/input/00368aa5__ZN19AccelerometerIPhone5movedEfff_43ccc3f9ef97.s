/* _ZN19AccelerometerIPhone5movedEfff
 * AccelerometerIPhone::moved(float, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66902
 * Address: 0x00368aa5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerIPhone
 * Source file candidate: AccelerometerIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66902
 * Status: analysis listing
 */

00368aa4 <_ZN19AccelerometerIPhone5movedEfff>:
  368aa4:	b510      	push	{r4, lr}
  368aa6:	2480      	movs	r4, #128
  368aa8:	0624      	lsls	r4, r4, #24
  368aaa:	1909      	adds	r1, r1, r4
  368aac:	1912      	adds	r2, r2, r4
  368aae:	191b      	adds	r3, r3, r4
  368ab0:	f7ff fe8c 	bl	3687cc <_ZN17AccelerometerBase5movedEfff>
  368ab4:	bd10      	pop	{r4, pc}
