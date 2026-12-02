/* _ZNK15TouchScreenBase9isEnabledEv
 * TouchScreenBase::isEnabled() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57082
 * Address: 0x003678a1  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57082
 * Status: analysis listing
 */

003678a0 <_ZNK15TouchScreenBase9isEnabledEv>:
  3678a0:	23e8      	movs	r3, #232
  3678a2:	005b      	lsls	r3, r3, #1
  3678a4:	5cc0      	ldrb	r0, [r0, r3]
  3678a6:	4770      	bx	lr
