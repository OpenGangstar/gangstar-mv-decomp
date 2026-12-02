/* _ZN14IFileStreamGlf4readEPhy
 * IFileStreamGlf::read(unsigned char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67667
 * Address: 0x00368c59  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStreamGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67667
 * Status: analysis listing
 */

00368c58 <_ZN14IFileStreamGlf4readEPhy>:
  368c58:	b510      	push	{r4, lr}
  368c5a:	6840      	ldr	r0, [r0, #4]
  368c5c:	6803      	ldr	r3, [r0, #0]
  368c5e:	68db      	ldr	r3, [r3, #12]
  368c60:	4798      	blx	r3
  368c62:	17c1      	asrs	r1, r0, #31
  368c64:	bd10      	pop	{r4, pc}
