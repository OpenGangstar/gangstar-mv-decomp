/* _ZN4RaceC1Ev
 * Race::Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67396
 * Address: 0x002e7a1d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67396
 * Status: analysis listing
 */

002e7a1c <_ZN4RaceC1Ev>:
  2e7a1c:	4b07      	ldr	r3, [pc, #28]	(2e7a3c <_ZN4RaceC1Ev+0x20>)
  2e7a1e:	4a08      	ldr	r2, [pc, #32]	(2e7a40 <_ZN4RaceC1Ev+0x24>)
  2e7a20:	447b      	add	r3, pc
  2e7a22:	589a      	ldr	r2, [r3, r2]
  2e7a24:	2300      	movs	r3, #0
  2e7a26:	6043      	str	r3, [r0, #4]
  2e7a28:	3208      	adds	r2, #8
  2e7a2a:	6002      	str	r2, [r0, #0]
  2e7a2c:	6083      	str	r3, [r0, #8]
  2e7a2e:	60c3      	str	r3, [r0, #12]
  2e7a30:	6103      	str	r3, [r0, #16]
  2e7a32:	6143      	str	r3, [r0, #20]
  2e7a34:	6183      	str	r3, [r0, #24]
  2e7a36:	61c3      	str	r3, [r0, #28]
  2e7a38:	6203      	str	r3, [r0, #32]
  2e7a3a:	4770      	bx	lr
  2e7a3c:	0038c164 	.word	0x0038c164
  2e7a40:	00002654 	.word	0x00002654
