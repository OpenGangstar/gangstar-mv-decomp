/* _ZN15TouchScreenBase6enableEv
 * TouchScreenBase::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50227
 * Address: 0x00367889  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50227
 * Status: analysis listing
 */

00367888 <_ZN15TouchScreenBase6enableEv>:
  367888:	23e8      	movs	r3, #232
  36788a:	005b      	lsls	r3, r3, #1
  36788c:	2201      	movs	r2, #1
  36788e:	54c2      	strb	r2, [r0, r3]
  367890:	4770      	bx	lr
