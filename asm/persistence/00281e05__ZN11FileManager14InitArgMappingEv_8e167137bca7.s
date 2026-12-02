/* _ZN11FileManager14InitArgMappingEv
 * FileManager::InitArgMapping()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55649
 * Address: 0x00281e05  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55649
 * Status: analysis listing
 */

00281e04 <_ZN11FileManager14InitArgMappingEv>:
  281e04:	b570      	push	{r4, r5, r6, lr}
  281e06:	4c08      	ldr	r4, [pc, #32]	(281e28 <_ZN11FileManager14InitArgMappingEv+0x24>)
  281e08:	4908      	ldr	r1, [pc, #32]	(281e2c <_ZN11FileManager14InitArgMappingEv+0x28>)
  281e0a:	2235      	movs	r2, #53
  281e0c:	447c      	add	r4, pc
  281e0e:	1861      	adds	r1, r4, r1
  281e10:	2301      	movs	r3, #1
  281e12:	200c      	movs	r0, #12
  281e14:	f7ff fb84 	bl	281520 <_Z11CustomAllocjPKcii>
  281e18:	2101      	movs	r1, #1
  281e1a:	1c05      	adds	r5, r0, #0
  281e1c:	f7ff ff4e 	bl	281cbc <_ZN11FileManagerC1Eb>
  281e20:	4b03      	ldr	r3, [pc, #12]	(281e30 <_ZN11FileManager14InitArgMappingEv+0x2c>)
  281e22:	58e3      	ldr	r3, [r4, r3]
  281e24:	601d      	str	r5, [r3, #0]
  281e26:	bd70      	pop	{r4, r5, r6, pc}
  281e28:	003f1d78 	.word	0x003f1d78
  281e2c:	fff43790 	.word	0xfff43790
  281e30:	00002900 	.word	0x00002900
