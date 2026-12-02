/* _ZN11FileManager4InitEv
 * FileManager::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57487
 * Address: 0x00281e35  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57487
 * Status: analysis listing
 */

00281e34 <_ZN11FileManager4InitEv>:
  281e34:	b570      	push	{r4, r5, r6, lr}
  281e36:	4c08      	ldr	r4, [pc, #32]	(281e58 <_ZN11FileManager4InitEv+0x24>)
  281e38:	4908      	ldr	r1, [pc, #32]	(281e5c <_ZN11FileManager4InitEv+0x28>)
  281e3a:	2230      	movs	r2, #48
  281e3c:	447c      	add	r4, pc
  281e3e:	1861      	adds	r1, r4, r1
  281e40:	2301      	movs	r3, #1
  281e42:	200c      	movs	r0, #12
  281e44:	f7ff fb6c 	bl	281520 <_Z11CustomAllocjPKcii>
  281e48:	2100      	movs	r1, #0
  281e4a:	1c05      	adds	r5, r0, #0
  281e4c:	f7ff ff36 	bl	281cbc <_ZN11FileManagerC1Eb>
  281e50:	4b03      	ldr	r3, [pc, #12]	(281e60 <_ZN11FileManager4InitEv+0x2c>)
  281e52:	58e3      	ldr	r3, [r4, r3]
  281e54:	601d      	str	r5, [r3, #0]
  281e56:	bd70      	pop	{r4, r5, r6, pc}
  281e58:	003f1d48 	.word	0x003f1d48
  281e5c:	fff43790 	.word	0xfff43790
  281e60:	00002900 	.word	0x00002900
