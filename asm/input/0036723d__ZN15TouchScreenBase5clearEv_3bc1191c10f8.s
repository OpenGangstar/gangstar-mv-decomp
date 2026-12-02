/* _ZN15TouchScreenBase5clearEv
 * TouchScreenBase::clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59381
 * Address: 0x0036723d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59381
 * Status: analysis listing
 */

0036723c <_ZN15TouchScreenBase5clearEv>:
  36723c:	b510      	push	{r4, lr}
  36723e:	21e0      	movs	r1, #224
  367240:	2300      	movs	r3, #0
  367242:	2400      	movs	r4, #0
  367244:	0049      	lsls	r1, r1, #1
  367246:	18c2      	adds	r2, r0, r3
  367248:	3234      	adds	r2, #52
  36724a:	3338      	adds	r3, #56
  36724c:	7014      	strb	r4, [r2, #0]
  36724e:	428b      	cmp	r3, r1
  367250:	d1f9      	bne.n	367246 <_ZN15TouchScreenBase5clearEv+0xa>
  367252:	bd10      	pop	{r4, pc}
