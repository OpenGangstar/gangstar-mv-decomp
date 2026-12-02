/* _ZN13FileSystemGlfC1Ev
 * FileSystemGlf::FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51583
 * Address: 0x00368cb1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51583
 * Status: analysis listing
 */

00368cb0 <_ZN13FileSystemGlfC1Ev>:
  368cb0:	b570      	push	{r4, r5, r6, lr}
  368cb2:	4c05      	ldr	r4, [pc, #20]	(368cc8 <_ZN13FileSystemGlfC1Ev+0x18>)
  368cb4:	1c05      	adds	r5, r0, #0
  368cb6:	f7ff ff61 	bl	368b7c <_ZN14FileSystemBaseC2Ev>
  368cba:	4b04      	ldr	r3, [pc, #16]	(368ccc <_ZN13FileSystemGlfC1Ev+0x1c>)
  368cbc:	447c      	add	r4, pc
  368cbe:	1c28      	adds	r0, r5, #0
  368cc0:	58e3      	ldr	r3, [r4, r3]
  368cc2:	3308      	adds	r3, #8
  368cc4:	602b      	str	r3, [r5, #0]
  368cc6:	bd70      	pop	{r4, r5, r6, pc}
  368cc8:	0030aec8 	.word	0x0030aec8
  368ccc:	0000162c 	.word	0x0000162c
