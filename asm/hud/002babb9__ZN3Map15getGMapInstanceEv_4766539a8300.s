/* _ZN3Map15getGMapInstanceEv
 * Map::getGMapInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68949
 * Address: 0x002babb9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68949
 * Status: analysis listing
 */

002babb8 <_ZN3Map15getGMapInstanceEv>:
  2babb8:	4b02      	ldr	r3, [pc, #8]	(2babc4 <_ZN3Map15getGMapInstanceEv+0xc>)
  2babba:	4a03      	ldr	r2, [pc, #12]	(2babc8 <_ZN3Map15getGMapInstanceEv+0x10>)
  2babbc:	447b      	add	r3, pc
  2babbe:	589b      	ldr	r3, [r3, r2]
  2babc0:	6818      	ldr	r0, [r3, #0]
  2babc2:	4770      	bx	lr
  2babc4:	003b8fc8 	.word	0x003b8fc8
  2babc8:	00000a4c 	.word	0x00000a4c
