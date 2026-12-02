/* _ZN11SceneCameraD0Ev
 * SceneCamera::~SceneCamera()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54850
 * Address: 0x00353c41  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneCamera
 * Source file candidate: SceneCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54850
 * Status: analysis listing
 */

00353c40 <_ZN11SceneCameraD0Ev>:
  353c40:	b510      	push	{r4, lr}
  353c42:	1c04      	adds	r4, r0, #0
  353c44:	f7ff ffda 	bl	353bfc <_ZN11SceneCameraD1Ev>
  353c48:	1c20      	adds	r0, r4, #0
  353c4a:	f72d fbeb 	bl	281424 <_ZdlPv>
  353c4e:	1c20      	adds	r0, r4, #0
  353c50:	bd10      	pop	{r4, pc}
