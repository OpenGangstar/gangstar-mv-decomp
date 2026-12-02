/* _ZN11DebugCameraD1Ev
 * DebugCamera::~DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70051
 * Address: 0x0035194d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70051
 * Status: analysis listing
 */

0035194c <_ZN11DebugCameraD1Ev>:
  35194c:	b510      	push	{r4, lr}
  35194e:	4b05      	ldr	r3, [pc, #20]	(351964 <_ZN11DebugCameraD1Ev+0x18>)
  351950:	4a05      	ldr	r2, [pc, #20]	(351968 <_ZN11DebugCameraD1Ev+0x1c>)
  351952:	1c04      	adds	r4, r0, #0
  351954:	447b      	add	r3, pc
  351956:	589a      	ldr	r2, [r3, r2]
  351958:	3208      	adds	r2, #8
  35195a:	6002      	str	r2, [r0, #0]
  35195c:	f7fe fbda 	bl	350114 <_ZN6CameraD2Ev>
  351960:	1c20      	adds	r0, r4, #0
  351962:	bd10      	pop	{r4, pc}
  351964:	00322230 	.word	0x00322230
  351968:	00000a1c 	.word	0x00000a1c
