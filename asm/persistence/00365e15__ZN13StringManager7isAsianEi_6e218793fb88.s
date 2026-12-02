/* _ZN13StringManager7isAsianEi
 * StringManager::isAsian(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69257
 * Address: 0x00365e15  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69257
 * Status: analysis listing
 */

00365e14 <_ZN13StringManager7isAsianEi>:
  365e14:	3805      	subs	r0, #5
  365e16:	2202      	movs	r2, #2
  365e18:	2300      	movs	r3, #0
  365e1a:	4282      	cmp	r2, r0
  365e1c:	415b      	adcs	r3, r3
  365e1e:	1c18      	adds	r0, r3, #0
  365e20:	4770      	bx	lr
