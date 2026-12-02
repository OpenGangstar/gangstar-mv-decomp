/* _ZN13FileSystemGlf9closeFileERP11IFileStream
 * FileSystemGlf::closeFile(IFileStream*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61875
 * Address: 0x00368d51  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61875
 * Status: analysis listing
 */

00368d50 <_ZN13FileSystemGlf9closeFileERP11IFileStream>:
  368d50:	b510      	push	{r4, lr}
  368d52:	6808      	ldr	r0, [r1, #0]
  368d54:	1c0c      	adds	r4, r1, #0
  368d56:	2800      	cmp	r0, #0
  368d58:	d002      	beq.n	368d60 <_ZN13FileSystemGlf9closeFileERP11IFileStream+0x10>
  368d5a:	6803      	ldr	r3, [r0, #0]
  368d5c:	685b      	ldr	r3, [r3, #4]
  368d5e:	4798      	blx	r3
  368d60:	2300      	movs	r3, #0
  368d62:	6023      	str	r3, [r4, #0]
  368d64:	bd10      	pop	{r4, pc}
