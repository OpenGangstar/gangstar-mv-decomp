/* _ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleMiniSaveButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71960
 * Address: 0x002c17fd  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71960
 * Status: analysis listing
 */

002c17fc <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>:
  2c17fc:	b510      	push	{r4, lr}
  2c17fe:	688b      	ldr	r3, [r1, #8]
  2c1800:	2b02      	cmp	r3, #2
  2c1802:	d000      	beq.n	2c1806 <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0xa>
  2c1804:	bd10      	pop	{r4, pc}
  2c1806:	f7c3 fbe7 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2c180a:	f7ff ffdf 	bl	2c17cc <_ZN12StateMachine9pushStateI10GSMinisaveEEPT_v>
  2c180e:	e7f9      	b.n	2c1804 <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton+0x8>
