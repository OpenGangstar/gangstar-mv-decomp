/* _ZNK13CameraManager9getLookAtEv
 * CameraManager::getLookAt() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55113
 * Address: 0x003508e9  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55113
 * Status: analysis listing
 */

003508e8 <_ZNK13CameraManager9getLookAtEv>:
  3508e8:	b510      	push	{r4, lr}
  3508ea:	6880      	ldr	r0, [r0, #8]
  3508ec:	f7ff fb56 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  3508f0:	bd10      	pop	{r4, pc}
