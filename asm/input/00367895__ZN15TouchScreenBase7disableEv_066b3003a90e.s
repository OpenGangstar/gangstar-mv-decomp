/* _ZN15TouchScreenBase7disableEv
 * TouchScreenBase::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63896
 * Address: 0x00367895  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63896
 * Status: analysis listing
 */

00367894 <_ZN15TouchScreenBase7disableEv>:
  367894:	23e8      	movs	r3, #232
  367896:	005b      	lsls	r3, r3, #1
  367898:	2200      	movs	r2, #0
  36789a:	54c2      	strb	r2, [r0, r3]
  36789c:	4770      	bx	lr
