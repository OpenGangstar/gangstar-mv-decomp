/* _Z11readWrapperPviiS_
 * readWrapper(void*, int, int, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65718
 * Address: 0x00283671  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:readWrapper; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65718
 * Status: analysis listing
 */

00283670 <_Z11readWrapperPviiS_>:
  283670:	b510      	push	{r4, lr}
  283672:	1c01      	adds	r1, r0, #0
  283674:	6818      	ldr	r0, [r3, #0]
  283676:	68c4      	ldr	r4, [r0, #12]
  283678:	1c18      	adds	r0, r3, #0
  28367a:	47a0      	blx	r4
  28367c:	bd10      	pop	{r4, pc}
