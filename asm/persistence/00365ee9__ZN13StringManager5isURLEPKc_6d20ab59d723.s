/* _ZN13StringManager5isURLEPKc
 * StringManager::isURL(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53049
 * Address: 0x00365ee9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53049
 * Status: analysis listing
 */

00365ee8 <_ZN13StringManager5isURLEPKc>:
  365ee8:	b510      	push	{r4, lr}
  365eea:	4b04      	ldr	r3, [pc, #16]	(365efc <_ZN13StringManager5isURLEPKc+0x14>)
  365eec:	4904      	ldr	r1, [pc, #16]	(365f00 <_ZN13StringManager5isURLEPKc+0x18>)
  365eee:	447b      	add	r3, pc
  365ef0:	1859      	adds	r1, r3, r1
  365ef2:	f719 e88c 	blx	27f00c <_stack+0x1ff00c>
  365ef6:	1e43      	subs	r3, r0, #1
  365ef8:	4198      	sbcs	r0, r3
  365efa:	bd10      	pop	{r4, pc}
  365efc:	0030dc96 	.word	0x0030dc96
  365f00:	fff51188 	.word	0xfff51188
