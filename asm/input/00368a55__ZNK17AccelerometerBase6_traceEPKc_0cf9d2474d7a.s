/* _ZNK17AccelerometerBase6_traceEPKc
 * AccelerometerBase::_trace(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56459
 * Address: 0x00368a55  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AccelerometerBase
 * Source file candidate: AccelerometerBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56459
 * Status: analysis listing
 */

00368a54 <_ZNK17AccelerometerBase6_traceEPKc>:
  368a54:	b510      	push	{r4, lr}
  368a56:	4b03      	ldr	r3, [pc, #12]	(368a64 <_ZNK17AccelerometerBase6_traceEPKc+0x10>)
  368a58:	4803      	ldr	r0, [pc, #12]	(368a68 <_ZNK17AccelerometerBase6_traceEPKc+0x14>)
  368a5a:	447b      	add	r3, pc
  368a5c:	1818      	adds	r0, r3, r0
  368a5e:	f725 fa99 	bl	28df94 <_ZN4Logs5traceEPKcS1_>
  368a62:	bd10      	pop	{r4, pc}
  368a64:	0030b12a 	.word	0x0030b12a
  368a68:	fff513a4 	.word	0xfff513a4
