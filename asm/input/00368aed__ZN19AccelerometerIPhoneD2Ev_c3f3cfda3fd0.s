/* _ZN19AccelerometerIPhoneD2Ev
 * AccelerometerIPhone::~AccelerometerIPhone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61824
 * Address: 0x00368aed  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerIPhone
 * Source file candidate: AccelerometerIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61824
 * Status: analysis listing
 */

00368aec <_ZN19AccelerometerIPhoneD2Ev>:
  368aec:	b510      	push	{r4, lr}
  368aee:	4b05      	ldr	r3, [pc, #20]	(368b04 <_ZN19AccelerometerIPhoneD2Ev+0x18>)
  368af0:	4a05      	ldr	r2, [pc, #20]	(368b08 <_ZN19AccelerometerIPhoneD2Ev+0x1c>)
  368af2:	1c04      	adds	r4, r0, #0
  368af4:	447b      	add	r3, pc
  368af6:	589a      	ldr	r2, [r3, r2]
  368af8:	3208      	adds	r2, #8
  368afa:	6002      	str	r2, [r0, #0]
  368afc:	f7ff fd72 	bl	3685e4 <_ZN17AccelerometerBaseD2Ev>
  368b00:	1c20      	adds	r0, r4, #0
  368b02:	bd10      	pop	{r4, pc}
  368b04:	0030b090 	.word	0x0030b090
  368b08:	000011b4 	.word	0x000011b4
