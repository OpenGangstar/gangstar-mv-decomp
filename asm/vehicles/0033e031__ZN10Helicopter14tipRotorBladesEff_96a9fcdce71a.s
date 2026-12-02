/* _ZN10Helicopter14tipRotorBladesEff
 * Helicopter::tipRotorBlades(float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49970
 * Address: 0x0033e031  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49970
 * Status: analysis listing
 */

0033e030 <_ZN10Helicopter14tipRotorBladesEff>:
  33e030:	4b02      	ldr	r3, [pc, #8]	(33e03c <_ZN10Helicopter14tipRotorBladesEff+0xc>)
  33e032:	50c1      	str	r1, [r0, r3]
  33e034:	2387      	movs	r3, #135
  33e036:	00db      	lsls	r3, r3, #3
  33e038:	50c2      	str	r2, [r0, r3]
  33e03a:	4770      	bx	lr
  33e03c:	00000434 	.word	0x00000434
