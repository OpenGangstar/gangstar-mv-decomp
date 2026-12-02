/* _ZN8RenderFX8PlayAnimEPKcS1_i
 * RenderFX::PlayAnim(char const*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71292
 * Address: 0x003b375d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71292
 * Status: analysis listing
 */

003b375c <_ZN8RenderFX8PlayAnimEPKcS1_i>:
  3b375c:	b510      	push	{r4, lr}
  3b375e:	2301      	movs	r3, #1
  3b3760:	f7ff ffee 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3b3764:	bd10      	pop	{r4, pc}
