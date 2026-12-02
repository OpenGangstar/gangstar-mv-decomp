/* _ZN14FileSystemBaseC2Ev
 * FileSystemBase::FileSystemBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71760
 * Address: 0x00368b7d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemBase
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71760
 * Status: analysis listing
 */

00368b7c <_ZN14FileSystemBaseC2Ev>:
  368b7c:	4b04      	ldr	r3, [pc, #16]	(368b90 <_ZN14FileSystemBaseC2Ev+0x14>)
  368b7e:	4a05      	ldr	r2, [pc, #20]	(368b94 <_ZN14FileSystemBaseC2Ev+0x18>)
  368b80:	447b      	add	r3, pc
  368b82:	589a      	ldr	r2, [r3, r2]
  368b84:	3208      	adds	r2, #8
  368b86:	6002      	str	r2, [r0, #0]
  368b88:	4a03      	ldr	r2, [pc, #12]	(368b98 <_ZN14FileSystemBaseC2Ev+0x1c>)
  368b8a:	589b      	ldr	r3, [r3, r2]
  368b8c:	6018      	str	r0, [r3, #0]
  368b8e:	4770      	bx	lr
  368b90:	0030b004 	.word	0x0030b004
  368b94:	000021d8 	.word	0x000021d8
  368b98:	00000aac 	.word	0x00000aac
