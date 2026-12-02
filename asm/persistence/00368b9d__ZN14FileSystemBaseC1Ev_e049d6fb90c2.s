/* _ZN14FileSystemBaseC1Ev
 * FileSystemBase::FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66238
 * Address: 0x00368b9d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66238
 * Status: analysis listing
 */

00368b9c <_ZN14FileSystemBaseC1Ev>:
  368b9c:	4b04      	ldr	r3, [pc, #16]	(368bb0 <_ZN14FileSystemBaseC1Ev+0x14>)
  368b9e:	4a05      	ldr	r2, [pc, #20]	(368bb4 <_ZN14FileSystemBaseC1Ev+0x18>)
  368ba0:	447b      	add	r3, pc
  368ba2:	589a      	ldr	r2, [r3, r2]
  368ba4:	3208      	adds	r2, #8
  368ba6:	6002      	str	r2, [r0, #0]
  368ba8:	4a03      	ldr	r2, [pc, #12]	(368bb8 <_ZN14FileSystemBaseC1Ev+0x1c>)
  368baa:	589b      	ldr	r3, [r3, r2]
  368bac:	6018      	str	r0, [r3, #0]
  368bae:	4770      	bx	lr
  368bb0:	0030afe4 	.word	0x0030afe4
  368bb4:	000021d8 	.word	0x000021d8
  368bb8:	00000aac 	.word	0x00000aac
