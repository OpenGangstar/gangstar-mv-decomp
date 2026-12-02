/* _ZN20OnFootControlHandler8enteringEv
 * OnFootControlHandler::entering()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53336
 * Address: 0x002c3195  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:OnFootControlHandler
 * Source file candidate: OnFootControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53336
 * Status: analysis listing
 */

002c3194 <_ZN20OnFootControlHandler8enteringEv>:
  2c3194:	b510      	push	{r4, lr}
  2c3196:	f08d fe69 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c319a:	f08d f8bb 	bl	350314 <_ZNK13CameraManager10hasEnteredEv>
  2c319e:	bd10      	pop	{r4, pc}
