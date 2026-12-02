/* _ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton
 * OnFootControlHandler::handleMiniSaveButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70277
 * Address: 0x002c2c29  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70277
 * Status: analysis listing
 */

002c2c28 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>:
  2c2c28:	b510      	push	{r4, lr}
  2c2c2a:	688b      	ldr	r3, [r1, #8]
  2c2c2c:	2b02      	cmp	r3, #2
  2c2c2e:	d000      	beq.n	2c2c32 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0xa>
  2c2c30:	bd10      	pop	{r4, pc}
  2c2c32:	f7c2 f9d1 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2c2c36:	f7fe fdc9 	bl	2c17cc <_ZN12StateMachine9pushStateI10GSMinisaveEEPT_v>
  2c2c3a:	e7f9      	b.n	2c2c30 <_ZN20OnFootControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0x8>
