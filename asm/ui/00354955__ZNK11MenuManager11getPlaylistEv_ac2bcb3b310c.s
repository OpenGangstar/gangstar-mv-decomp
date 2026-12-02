/* _ZNK11MenuManager11getPlaylistEv
 * MenuManager::getPlaylist() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60344
 * Address: 0x00354955  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60344
 * Status: analysis listing
 */

00354954 <_ZNK11MenuManager11getPlaylistEv>:
  354954:	4b02      	ldr	r3, [pc, #8]	(354960 <_ZNK11MenuManager11getPlaylistEv+0xc>)
  354956:	4a03      	ldr	r2, [pc, #12]	(354964 <_ZNK11MenuManager11getPlaylistEv+0x10>)
  354958:	447b      	add	r3, pc
  35495a:	589b      	ldr	r3, [r3, r2]
  35495c:	6818      	ldr	r0, [r3, #0]
  35495e:	4770      	bx	lr
  354960:	0031f22c 	.word	0x0031f22c
  354964:	00002c00 	.word	0x00002c00
