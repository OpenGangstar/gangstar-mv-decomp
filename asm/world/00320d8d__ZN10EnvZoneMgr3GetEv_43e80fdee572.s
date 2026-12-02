/* _ZN10EnvZoneMgr3GetEv
 * EnvZoneMgr::Get()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70856
 * Address: 0x00320d8d  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70856
 * Status: analysis listing
 */

00320d8c <_ZN10EnvZoneMgr3GetEv>:
  320d8c:	4b02      	ldr	r3, [pc, #8]	(320d98 <_ZN10EnvZoneMgr3GetEv+0xc>)
  320d8e:	4a03      	ldr	r2, [pc, #12]	(320d9c <_ZN10EnvZoneMgr3GetEv+0x10>)
  320d90:	447b      	add	r3, pc
  320d92:	589b      	ldr	r3, [r3, r2]
  320d94:	6818      	ldr	r0, [r3, #0]
  320d96:	4770      	bx	lr
  320d98:	00352df4 	.word	0x00352df4
  320d9c:	00001184 	.word	0x00001184
