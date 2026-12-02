/* _ZN16AccelerometerGlfC1ERN3glf12InputManagerE
 * AccelerometerGlf::AccelerometerGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49124
 * Address: 0x00368a0d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49124
 * Status: analysis listing
 */

00368a0c <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE>:
  368a0c:	b570      	push	{r4, r5, r6, lr}
  368a0e:	4d06      	ldr	r5, [pc, #24]	(368a28 <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE+0x1c>)
  368a10:	1c04      	adds	r4, r0, #0
  368a12:	1c0e      	adds	r6, r1, #0
  368a14:	f7ff ffe0 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  368a18:	4b04      	ldr	r3, [pc, #16]	(368a2c <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE+0x20>)
  368a1a:	447d      	add	r5, pc
  368a1c:	64e6      	str	r6, [r4, #76]
  368a1e:	58eb      	ldr	r3, [r5, r3]
  368a20:	1c20      	adds	r0, r4, #0
  368a22:	3308      	adds	r3, #8
  368a24:	6023      	str	r3, [r4, #0]
  368a26:	bd70      	pop	{r4, r5, r6, pc}
  368a28:	0030b16a 	.word	0x0030b16a
  368a2c:	00001d94 	.word	0x00001d94
