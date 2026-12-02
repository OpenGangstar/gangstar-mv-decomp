/* _ZN13FileSystemGlfD2Ev
 * FileSystemGlf::~FileSystemGlf()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59931
 * Address: 0x00368cd1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59931
 * Status: analysis listing
 */

00368cd0 <_ZN13FileSystemGlfD2Ev>:
  368cd0:	b510      	push	{r4, lr}
  368cd2:	4b05      	ldr	r3, [pc, #20]	(368ce8 <_ZN13FileSystemGlfD2Ev+0x18>)
  368cd4:	4a05      	ldr	r2, [pc, #20]	(368cec <_ZN13FileSystemGlfD2Ev+0x1c>)
  368cd6:	1c04      	adds	r4, r0, #0
  368cd8:	447b      	add	r3, pc
  368cda:	589a      	ldr	r2, [r3, r2]
  368cdc:	3208      	adds	r2, #8
  368cde:	6002      	str	r2, [r0, #0]
  368ce0:	f7ff ff6c 	bl	368bbc <_ZN14FileSystemBaseD2Ev>
  368ce4:	1c20      	adds	r0, r4, #0
  368ce6:	bd10      	pop	{r4, pc}
  368ce8:	0030aeac 	.word	0x0030aeac
  368cec:	0000162c 	.word	0x0000162c
