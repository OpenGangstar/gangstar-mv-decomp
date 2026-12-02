/* _ZNK14IFileStreamGlf4tellEv
 * IFileStreamGlf::tell() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54605
 * Address: 0x00368c81  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54605
 * Status: analysis listing
 */

00368c80 <_ZNK14IFileStreamGlf4tellEv>:
  368c80:	b510      	push	{r4, lr}
  368c82:	6840      	ldr	r0, [r0, #4]
  368c84:	6803      	ldr	r3, [r0, #0]
  368c86:	6a5b      	ldr	r3, [r3, #36]
  368c88:	4798      	blx	r3
  368c8a:	17c1      	asrs	r1, r0, #31
  368c8c:	bd10      	pop	{r4, pc}
