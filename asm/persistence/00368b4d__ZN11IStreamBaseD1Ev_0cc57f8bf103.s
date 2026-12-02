/* _ZN11IStreamBaseD1Ev
 * IStreamBase::~IStreamBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53231
 * Address: 0x00368b4d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IStreamBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53231
 * Status: analysis listing
 */

00368b4c <_ZN11IStreamBaseD1Ev>:
  368b4c:	4b03      	ldr	r3, [pc, #12]	(368b5c <_ZN11IStreamBaseD1Ev+0x10>)
  368b4e:	4a04      	ldr	r2, [pc, #16]	(368b60 <_ZN11IStreamBaseD1Ev+0x14>)
  368b50:	447b      	add	r3, pc
  368b52:	589a      	ldr	r2, [r3, r2]
  368b54:	3208      	adds	r2, #8
  368b56:	6002      	str	r2, [r0, #0]
  368b58:	4770      	bx	lr
  368b5a:	46c0      	nop			(mov r8, r8)
  368b5c:	0030b034 	.word	0x0030b034
  368b60:	0000211c 	.word	0x0000211c
