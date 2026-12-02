/* _ZN19AccelerometerIPhoneC1Ev
 * AccelerometerIPhone::AccelerometerIPhone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51660
 * Address: 0x00368b0d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerIPhone
 * Source file candidate: AccelerometerIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51660
 * Status: analysis listing
 */

00368b0c <_ZN19AccelerometerIPhoneC1Ev>:
  368b0c:	b570      	push	{r4, r5, r6, lr}
  368b0e:	4c05      	ldr	r4, [pc, #20]	(368b24 <_ZN19AccelerometerIPhoneC1Ev+0x18>)
  368b10:	1c05      	adds	r5, r0, #0
  368b12:	f7ff ff61 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  368b16:	4b04      	ldr	r3, [pc, #16]	(368b28 <_ZN19AccelerometerIPhoneC1Ev+0x1c>)
  368b18:	447c      	add	r4, pc
  368b1a:	1c28      	adds	r0, r5, #0
  368b1c:	58e3      	ldr	r3, [r4, r3]
  368b1e:	3308      	adds	r3, #8
  368b20:	602b      	str	r3, [r5, #0]
  368b22:	bd70      	pop	{r4, r5, r6, pc}
  368b24:	0030b06c 	.word	0x0030b06c
  368b28:	000011b4 	.word	0x000011b4
