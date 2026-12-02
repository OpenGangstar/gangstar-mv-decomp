/* _ZN13FileSystemGlfC2Ev
 * FileSystemGlf::FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64514
 * Address: 0x00368c91  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64514
 * Status: analysis listing
 */

00368c90 <_ZN13FileSystemGlfC2Ev>:
  368c90:	b570      	push	{r4, r5, r6, lr}
  368c92:	4c05      	ldr	r4, [pc, #20]	(368ca8 <_ZN13FileSystemGlfC2Ev+0x18>)
  368c94:	1c05      	adds	r5, r0, #0
  368c96:	f7ff ff71 	bl	368b7c <_ZN14FileSystemBaseC2Ev>
  368c9a:	4b04      	ldr	r3, [pc, #16]	(368cac <_ZN13FileSystemGlfC2Ev+0x1c>)
  368c9c:	447c      	add	r4, pc
  368c9e:	1c28      	adds	r0, r5, #0
  368ca0:	58e3      	ldr	r3, [r4, r3]
  368ca2:	3308      	adds	r3, #8
  368ca4:	602b      	str	r3, [r5, #0]
  368ca6:	bd70      	pop	{r4, r5, r6, pc}
  368ca8:	0030aee8 	.word	0x0030aee8
  368cac:	0000162c 	.word	0x0000162c
