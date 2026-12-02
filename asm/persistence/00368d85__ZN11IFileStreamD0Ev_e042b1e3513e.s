/* _ZN11IFileStreamD0Ev
 * IFileStream::~IFileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48255
 * Address: 0x00368d85  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStream
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48255
 * Status: analysis listing
 */

00368d84 <_ZN11IFileStreamD0Ev>:
  368d84:	b510      	push	{r4, lr}
  368d86:	4b05      	ldr	r3, [pc, #20]	(368d9c <_ZN11IFileStreamD0Ev+0x18>)
  368d88:	4a05      	ldr	r2, [pc, #20]	(368da0 <_ZN11IFileStreamD0Ev+0x1c>)
  368d8a:	1c04      	adds	r4, r0, #0
  368d8c:	447b      	add	r3, pc
  368d8e:	589a      	ldr	r2, [r3, r2]
  368d90:	3208      	adds	r2, #8
  368d92:	6002      	str	r2, [r0, #0]
  368d94:	f718 fb46 	bl	281424 <_ZdlPv>
  368d98:	1c20      	adds	r0, r4, #0
  368d9a:	bd10      	pop	{r4, pc}
  368d9c:	0030adf8 	.word	0x0030adf8
  368da0:	0000211c 	.word	0x0000211c
