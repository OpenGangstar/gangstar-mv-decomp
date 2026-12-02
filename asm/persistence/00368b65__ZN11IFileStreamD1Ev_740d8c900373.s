/* _ZN11IFileStreamD1Ev
 * IFileStream::~IFileStream()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61515
 * Address: 0x00368b65  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:IFileStream
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61515
 * Status: analysis listing
 */

00368b64 <_ZN11IFileStreamD1Ev>:
  368b64:	4b03      	ldr	r3, [pc, #12]	(368b74 <_ZN11IFileStreamD1Ev+0x10>)
  368b66:	4a04      	ldr	r2, [pc, #16]	(368b78 <_ZN11IFileStreamD1Ev+0x14>)
  368b68:	447b      	add	r3, pc
  368b6a:	589a      	ldr	r2, [r3, r2]
  368b6c:	3208      	adds	r2, #8
  368b6e:	6002      	str	r2, [r0, #0]
  368b70:	4770      	bx	lr
  368b72:	46c0      	nop			(mov r8, r8)
  368b74:	0030b01c 	.word	0x0030b01c
  368b78:	0000211c 	.word	0x0000211c
