/* _ZN14FileSystemBaseD2Ev
 * FileSystemBase::~FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57506
 * Address: 0x00368bbd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57506
 * Status: analysis listing
 */

00368bbc <_ZN14FileSystemBaseD2Ev>:
  368bbc:	4b05      	ldr	r3, [pc, #20]	(368bd4 <_ZN14FileSystemBaseD2Ev+0x18>)
  368bbe:	4a06      	ldr	r2, [pc, #24]	(368bd8 <_ZN14FileSystemBaseD2Ev+0x1c>)
  368bc0:	447b      	add	r3, pc
  368bc2:	589a      	ldr	r2, [r3, r2]
  368bc4:	3208      	adds	r2, #8
  368bc6:	6002      	str	r2, [r0, #0]
  368bc8:	4a04      	ldr	r2, [pc, #16]	(368bdc <_ZN14FileSystemBaseD2Ev+0x20>)
  368bca:	589b      	ldr	r3, [r3, r2]
  368bcc:	2200      	movs	r2, #0
  368bce:	601a      	str	r2, [r3, #0]
  368bd0:	4770      	bx	lr
  368bd2:	46c0      	nop			(mov r8, r8)
  368bd4:	0030afc4 	.word	0x0030afc4
  368bd8:	000021d8 	.word	0x000021d8
  368bdc:	00000aac 	.word	0x00000aac
