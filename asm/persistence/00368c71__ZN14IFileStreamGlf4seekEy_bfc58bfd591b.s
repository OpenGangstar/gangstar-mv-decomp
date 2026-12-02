/* _ZN14IFileStreamGlf4seekEy
 * IFileStreamGlf::seek(unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67309
 * Address: 0x00368c71  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67309
 * Status: analysis listing
 */

00368c70 <_ZN14IFileStreamGlf4seekEy>:
  368c70:	b510      	push	{r4, lr}
  368c72:	6840      	ldr	r0, [r0, #4]
  368c74:	1c11      	adds	r1, r2, #0
  368c76:	2200      	movs	r2, #0
  368c78:	6803      	ldr	r3, [r0, #0]
  368c7a:	699b      	ldr	r3, [r3, #24]
  368c7c:	4798      	blx	r3
  368c7e:	bd10      	pop	{r4, pc}
