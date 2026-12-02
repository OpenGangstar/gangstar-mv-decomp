/* _ZN7Widgets7Mission5AbortEv
 * Widgets::Mission::Abort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46831
 * Address: 0x00361ca9  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46831
 * Status: analysis listing
 */

00361ca8 <_ZN7Widgets7Mission5AbortEv>:
  361ca8:	b570      	push	{r4, r5, r6, lr}
  361caa:	1c05      	adds	r5, r0, #0
  361cac:	f76c f854 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  361cb0:	1c06      	adds	r6, r0, #0
  361cb2:	f76c f851 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  361cb6:	6844      	ldr	r4, [r0, #4]
  361cb8:	1c20      	adds	r0, r4, #0
  361cba:	f783 f84d 	bl	2e4d58 <_ZNK7Mission12failureCountEv>
  361cbe:	1c41      	adds	r1, r0, #1
  361cc0:	1c20      	adds	r0, r4, #0
  361cc2:	f783 f855 	bl	2e4d70 <_ZN7Mission15setFailureCountEi>
  361cc6:	1c30      	adds	r0, r6, #0
  361cc8:	f76c f96a 	bl	2cdfa0 <_ZN12StoryManager12missionAbortEv>
  361ccc:	2300      	movs	r3, #0
  361cce:	61ab      	str	r3, [r5, #24]
  361cd0:	bd70      	pop	{r4, r5, r6, pc}
