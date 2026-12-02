/* _Z12CreateGLLivei
 * CreateGLLive(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52797
 * Address: 0x0035b255  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:CreateGLLive; source-marker subsystem differs:ui
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52797
 * Status: analysis listing
 */

0035b254 <_Z12CreateGLLivei>:
  35b254:	b510      	push	{r4, lr}
  35b256:	f018 f803 	bl	373260 <nativeOpenGLive>
  35b25a:	bd10      	pop	{r4, pc}
