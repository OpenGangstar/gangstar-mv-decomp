/* _ZN14FileSystemBaseD1Ev
 * FileSystemBase::~FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58630
 * Address: 0x00368be1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58630
 * Status: analysis listing
 */

00368be0 <_ZN14FileSystemBaseD1Ev>:
  368be0:	4b05      	ldr	r3, [pc, #20]	(368bf8 <_ZN14FileSystemBaseD1Ev+0x18>)
  368be2:	4a06      	ldr	r2, [pc, #24]	(368bfc <_ZN14FileSystemBaseD1Ev+0x1c>)
  368be4:	447b      	add	r3, pc
  368be6:	589a      	ldr	r2, [r3, r2]
  368be8:	3208      	adds	r2, #8
  368bea:	6002      	str	r2, [r0, #0]
  368bec:	4a04      	ldr	r2, [pc, #16]	(368c00 <_ZN14FileSystemBaseD1Ev+0x20>)
  368bee:	589b      	ldr	r3, [r3, r2]
  368bf0:	2200      	movs	r2, #0
  368bf2:	601a      	str	r2, [r3, #0]
  368bf4:	4770      	bx	lr
  368bf6:	46c0      	nop			(mov r8, r8)
  368bf8:	0030afa0 	.word	0x0030afa0
  368bfc:	000021d8 	.word	0x000021d8
  368c00:	00000aac 	.word	0x00000aac
