/* _ZN6Stream4PeekEPvi
 * Stream::Peek(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54408
 * Address: 0x0036a13d  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Stream
 * Source file candidate: Stream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54408
 * Status: analysis listing
 */

0036a13c <_ZN6Stream4PeekEPvi>:
  36a13c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36a13e:	6803      	ldr	r3, [r0, #0]
  36a140:	1c04      	adds	r4, r0, #0
  36a142:	1c0e      	adds	r6, r1, #0
  36a144:	699b      	ldr	r3, [r3, #24]
  36a146:	1c15      	adds	r5, r2, #0
  36a148:	4798      	blx	r3
  36a14a:	6823      	ldr	r3, [r4, #0]
  36a14c:	1c07      	adds	r7, r0, #0
  36a14e:	1c31      	adds	r1, r6, #0
  36a150:	1c2a      	adds	r2, r5, #0
  36a152:	68db      	ldr	r3, [r3, #12]
  36a154:	1c20      	adds	r0, r4, #0
  36a156:	4798      	blx	r3
  36a158:	6823      	ldr	r3, [r4, #0]
  36a15a:	1c05      	adds	r5, r0, #0
  36a15c:	1c39      	adds	r1, r7, #0
  36a15e:	1c20      	adds	r0, r4, #0
  36a160:	695b      	ldr	r3, [r3, #20]
  36a162:	2200      	movs	r2, #0
  36a164:	4798      	blx	r3
  36a166:	1c28      	adds	r0, r5, #0
  36a168:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
