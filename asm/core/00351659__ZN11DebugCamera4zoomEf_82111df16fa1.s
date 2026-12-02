/* _ZN11DebugCamera4zoomEf
 * DebugCamera::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63085
 * Address: 0x00351659  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63085
 * Status: analysis listing
 */

00351658 <_ZN11DebugCamera4zoomEf>:
  351658:	b510      	push	{r4, lr}
  35165a:	1c0c      	adds	r4, r1, #0
  35165c:	f7ff fc06 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  351660:	1c21      	adds	r1, r4, #0
  351662:	f7fe fdfd 	bl	350260 <_ZN13CameraManager6setFOVEf>
  351666:	bd10      	pop	{r4, pc}
