/* _ZN11DebugCameraD2Ev
 * DebugCamera::~DebugCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70400
 * Address: 0x0035196d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70400
 * Status: analysis listing
 */

0035196c <_ZN11DebugCameraD2Ev>:
  35196c:	b510      	push	{r4, lr}
  35196e:	4b05      	ldr	r3, [pc, #20]	(351984 <_ZN11DebugCameraD2Ev+0x18>)
  351970:	4a05      	ldr	r2, [pc, #20]	(351988 <_ZN11DebugCameraD2Ev+0x1c>)
  351972:	1c04      	adds	r4, r0, #0
  351974:	447b      	add	r3, pc
  351976:	589a      	ldr	r2, [r3, r2]
  351978:	3208      	adds	r2, #8
  35197a:	6002      	str	r2, [r0, #0]
  35197c:	f7fe fbca 	bl	350114 <_ZN6CameraD2Ev>
  351980:	1c20      	adds	r0, r4, #0
  351982:	bd10      	pop	{r4, pc}
  351984:	00322210 	.word	0x00322210
  351988:	00000a1c 	.word	0x00000a1c
