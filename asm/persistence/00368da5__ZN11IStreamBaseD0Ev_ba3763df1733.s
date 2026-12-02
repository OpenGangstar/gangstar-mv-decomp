/* _ZN11IStreamBaseD0Ev
 * IStreamBase::~IStreamBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58158
 * Address: 0x00368da5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IStreamBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58158
 * Status: analysis listing
 */

00368da4 <_ZN11IStreamBaseD0Ev>:
  368da4:	b510      	push	{r4, lr}
  368da6:	4b05      	ldr	r3, [pc, #20]	(368dbc <_ZN11IStreamBaseD0Ev+0x18>)
  368da8:	4a05      	ldr	r2, [pc, #20]	(368dc0 <_ZN11IStreamBaseD0Ev+0x1c>)
  368daa:	1c04      	adds	r4, r0, #0
  368dac:	447b      	add	r3, pc
  368dae:	589a      	ldr	r2, [r3, r2]
  368db0:	3208      	adds	r2, #8
  368db2:	6002      	str	r2, [r0, #0]
  368db4:	f718 fb36 	bl	281424 <_ZdlPv>
  368db8:	1c20      	adds	r0, r4, #0
  368dba:	bd10      	pop	{r4, pc}
  368dbc:	0030add8 	.word	0x0030add8
  368dc0:	0000211c 	.word	0x0000211c
