/* _ZNK14IFileStreamGlf4sizeEv
 * IFileStreamGlf::size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49482
 * Address: 0x00368c41  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49482
 * Status: analysis listing
 */

00368c40 <_ZNK14IFileStreamGlf4sizeEv>:
  368c40:	b510      	push	{r4, lr}
  368c42:	6840      	ldr	r0, [r0, #4]
  368c44:	6803      	ldr	r3, [r0, #0]
  368c46:	6a1b      	ldr	r3, [r3, #32]
  368c48:	4798      	blx	r3
  368c4a:	17c1      	asrs	r1, r0, #31
  368c4c:	bd10      	pop	{r4, pc}
