/* _ZN21DrivingControlHandler4exitEv
 * DrivingControlHandler::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51405
 * Address: 0x002c18c1  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51405
 * Status: analysis listing
 */

002c18c0 <_ZN21DrivingControlHandler4exitEv>:
  2c18c0:	b510      	push	{r4, lr}
  2c18c2:	f08f fad3 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c18c6:	2100      	movs	r1, #0
  2c18c8:	f08f f974 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c18cc:	bd10      	pop	{r4, pc}
