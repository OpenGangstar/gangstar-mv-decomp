/* _ZN4RaceC2Ev
 * Race::Race()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57019
 * Address: 0x002e7a45  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57019
 * Status: analysis listing
 */

002e7a44 <_ZN4RaceC2Ev>:
  2e7a44:	4b07      	ldr	r3, [pc, #28]	(2e7a64 <_ZN4RaceC2Ev+0x20>)
  2e7a46:	4a08      	ldr	r2, [pc, #32]	(2e7a68 <_ZN4RaceC2Ev+0x24>)
  2e7a48:	447b      	add	r3, pc
  2e7a4a:	589a      	ldr	r2, [r3, r2]
  2e7a4c:	2300      	movs	r3, #0
  2e7a4e:	6043      	str	r3, [r0, #4]
  2e7a50:	3208      	adds	r2, #8
  2e7a52:	6002      	str	r2, [r0, #0]
  2e7a54:	6083      	str	r3, [r0, #8]
  2e7a56:	60c3      	str	r3, [r0, #12]
  2e7a58:	6103      	str	r3, [r0, #16]
  2e7a5a:	6143      	str	r3, [r0, #20]
  2e7a5c:	6183      	str	r3, [r0, #24]
  2e7a5e:	61c3      	str	r3, [r0, #28]
  2e7a60:	6203      	str	r3, [r0, #32]
  2e7a62:	4770      	bx	lr
  2e7a64:	0038c13c 	.word	0x0038c13c
  2e7a68:	00002654 	.word	0x00002654
