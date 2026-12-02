/* _Z11openWrapperPKcN3vox17VoxFileAccessModeE
 * openWrapper(char const*, vox::VoxFileAccessMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59670
 * Address: 0x0028364d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:openWrapper; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59670
 * Status: analysis listing
 */

0028364c <_Z11openWrapperPKcN3vox17VoxFileAccessModeE>:
  28364c:	b510      	push	{r4, lr}
  28364e:	1c04      	adds	r4, r0, #0
  283650:	f7fe feda 	bl	282408 <_ZN11Application11GetInstanceEv>
  283654:	4b03      	ldr	r3, [pc, #12]	(283664 <_Z11openWrapperPKcN3vox17VoxFileAccessModeE+0x18>)
  283656:	1c21      	adds	r1, r4, #0
  283658:	58c3      	ldr	r3, [r0, r3]
  28365a:	6b58      	ldr	r0, [r3, #52]
  28365c:	6803      	ldr	r3, [r0, #0]
  28365e:	68db      	ldr	r3, [r3, #12]
  283660:	4798      	blx	r3
  283662:	bd10      	pop	{r4, pc}
  283664:	000179bc 	.word	0x000179bc
