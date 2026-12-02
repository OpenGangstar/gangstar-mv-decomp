/* _ZN20SniperControlHandler8enteringEv
 * SniperControlHandler::entering()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67647
 * Address: 0x002c3549  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67647
 * Status: analysis listing
 */

002c3548 <_ZN20SniperControlHandler8enteringEv>:
  2c3548:	b510      	push	{r4, lr}
  2c354a:	f08d fc8f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c354e:	f08c fee1 	bl	350314 <_ZNK13CameraManager10hasEnteredEv>
  2c3552:	bd10      	pop	{r4, pc}
