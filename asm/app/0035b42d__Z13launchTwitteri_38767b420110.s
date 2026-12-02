/* _Z13launchTwitteri
 * launchTwitter(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61740
 * Address: 0x0035b42d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:launchTwitter; source-marker subsystem differs:ui
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61740
 * Status: analysis listing
 */

0035b42c <_Z13launchTwitteri>:
  35b42c:	b510      	push	{r4, lr}
  35b42e:	4b03      	ldr	r3, [pc, #12]	(35b43c <_Z13launchTwitteri+0x10>)
  35b430:	4803      	ldr	r0, [pc, #12]	(35b440 <_Z13launchTwitteri+0x14>)
  35b432:	447b      	add	r3, pc
  35b434:	1818      	adds	r0, r3, r0
  35b436:	f017 ff59 	bl	3732ec <nativeOpenBrowser>
  35b43a:	bd10      	pop	{r4, pc}
  35b43c:	00318752 	.word	0x00318752
  35b440:	fff4fe70 	.word	0xfff4fe70
