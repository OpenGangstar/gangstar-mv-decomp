/* _ZN4Cash7addCashEi
 * Cash::addCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63605
 * Address: 0x002b9865  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63605
 * Status: analysis listing
 */

002b9864 <_ZN4Cash7addCashEi>:
  2b9864:	6d83      	ldr	r3, [r0, #88]
  2b9866:	2201      	movs	r2, #1
  2b9868:	1859      	adds	r1, r3, r1
  2b986a:	238c      	movs	r3, #140
  2b986c:	6581      	str	r1, [r0, #88]
  2b986e:	54c2      	strb	r2, [r0, r3]
  2b9870:	4770      	bx	lr
