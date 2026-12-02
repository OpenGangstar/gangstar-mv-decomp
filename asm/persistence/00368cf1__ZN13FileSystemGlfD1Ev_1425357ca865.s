/* _ZN13FileSystemGlfD1Ev
 * FileSystemGlf::~FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48614
 * Address: 0x00368cf1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48614
 * Status: analysis listing
 */

00368cf0 <_ZN13FileSystemGlfD1Ev>:
  368cf0:	b510      	push	{r4, lr}
  368cf2:	4b05      	ldr	r3, [pc, #20]	(368d08 <_ZN13FileSystemGlfD1Ev+0x18>)
  368cf4:	4a05      	ldr	r2, [pc, #20]	(368d0c <_ZN13FileSystemGlfD1Ev+0x1c>)
  368cf6:	1c04      	adds	r4, r0, #0
  368cf8:	447b      	add	r3, pc
  368cfa:	589a      	ldr	r2, [r3, r2]
  368cfc:	3208      	adds	r2, #8
  368cfe:	6002      	str	r2, [r0, #0]
  368d00:	f7ff ff5c 	bl	368bbc <_ZN14FileSystemBaseD2Ev>
  368d04:	1c20      	adds	r0, r4, #0
  368d06:	bd10      	pop	{r4, pc}
  368d08:	0030ae8c 	.word	0x0030ae8c
  368d0c:	0000162c 	.word	0x0000162c
