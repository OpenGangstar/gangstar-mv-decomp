/* _ZN19AccelerometerIPhoneC2Ev
 * AccelerometerIPhone::AccelerometerIPhone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69732
 * Address: 0x00368b2d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerIPhone
 * Source file candidate: AccelerometerIPhone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69732
 * Status: analysis listing
 */

00368b2c <_ZN19AccelerometerIPhoneC2Ev>:
  368b2c:	b570      	push	{r4, r5, r6, lr}
  368b2e:	4c05      	ldr	r4, [pc, #20]	(368b44 <_ZN19AccelerometerIPhoneC2Ev+0x18>)
  368b30:	1c05      	adds	r5, r0, #0
  368b32:	f7ff ff51 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  368b36:	4b04      	ldr	r3, [pc, #16]	(368b48 <_ZN19AccelerometerIPhoneC2Ev+0x1c>)
  368b38:	447c      	add	r4, pc
  368b3a:	1c28      	adds	r0, r5, #0
  368b3c:	58e3      	ldr	r3, [r4, r3]
  368b3e:	3308      	adds	r3, #8
  368b40:	602b      	str	r3, [r5, #0]
  368b42:	bd70      	pop	{r4, r5, r6, pc}
  368b44:	0030b04c 	.word	0x0030b04c
  368b48:	000011b4 	.word	0x000011b4
