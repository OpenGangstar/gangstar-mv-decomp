/* _ZN19AccelerometerIPhoneD1Ev
 * AccelerometerIPhone::~AccelerometerIPhone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56650
 * Address: 0x00368ab9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerIPhone
 * Source file candidate: AccelerometerIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56650
 * Status: analysis listing
 */

00368ab8 <_ZN19AccelerometerIPhoneD1Ev>:
  368ab8:	b510      	push	{r4, lr}
  368aba:	4b05      	ldr	r3, [pc, #20]	(368ad0 <_ZN19AccelerometerIPhoneD1Ev+0x18>)
  368abc:	4a05      	ldr	r2, [pc, #20]	(368ad4 <_ZN19AccelerometerIPhoneD1Ev+0x1c>)
  368abe:	1c04      	adds	r4, r0, #0
  368ac0:	447b      	add	r3, pc
  368ac2:	589a      	ldr	r2, [r3, r2]
  368ac4:	3208      	adds	r2, #8
  368ac6:	6002      	str	r2, [r0, #0]
  368ac8:	f7ff fd8c 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  368acc:	1c20      	adds	r0, r4, #0
  368ace:	bd10      	pop	{r4, pc}
  368ad0:	0030b0c4 	.word	0x0030b0c4
  368ad4:	000011b4 	.word	0x000011b4
