/* _ZN16AccelerometerGlfC2ERN3glf12InputManagerE
 * AccelerometerGlf::AccelerometerGlf(glf::InputManager&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49883
 * Address: 0x00368a31  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerGlf
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49883
 * Status: analysis listing
 */

00368a30 <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE>:
  368a30:	b570      	push	{r4, r5, r6, lr}
  368a32:	4d06      	ldr	r5, [pc, #24]	(368a4c <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE+0x1c>)
  368a34:	1c04      	adds	r4, r0, #0
  368a36:	1c0e      	adds	r6, r1, #0
  368a38:	f7ff ffce 	bl	3689d8 <_ZN17AccelerometerBaseC2Ev>
  368a3c:	4b04      	ldr	r3, [pc, #16]	(368a50 <_ZN16AccelerometerGlfC2ERN3glf12InputManagerE+0x20>)
  368a3e:	447d      	add	r5, pc
  368a40:	64e6      	str	r6, [r4, #76]
  368a42:	58eb      	ldr	r3, [r5, r3]
  368a44:	1c20      	adds	r0, r4, #0
  368a46:	3308      	adds	r3, #8
  368a48:	6023      	str	r3, [r4, #0]
  368a4a:	bd70      	pop	{r4, r5, r6, pc}
  368a4c:	0030b146 	.word	0x0030b146
  368a50:	00001d94 	.word	0x00001d94
