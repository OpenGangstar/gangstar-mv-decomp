/* _ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65843
 * Address: 0x002c2c81  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65843
 * Status: analysis listing
 */

002c2c80 <_ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  2c2c80:	b510      	push	{r4, lr}
  2c2c82:	688b      	ldr	r3, [r1, #8]
  2c2c84:	3b01      	subs	r3, #1
  2c2c86:	2b02      	cmp	r3, #2
  2c2c88:	d908      	bls.n	2c2c9c <_ZN20OnFootControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x1c>
  2c2c8a:	6843      	ldr	r3, [r0, #4]
  2c2c8c:	2101      	movs	r1, #1
  2c2c8e:	1f18      	subs	r0, r3, #4
  2c2c90:	1e5a      	subs	r2, r3, #1
  2c2c92:	4193      	sbcs	r3, r2
  2c2c94:	425b      	negs	r3, r3
  2c2c96:	4018      	ands	r0, r3
  2c2c98:	f067 feb4 	bl	32aa04 <_ZN6Player11initDrivingEb>
  2c2c9c:	bd10      	pop	{r4, pc}
