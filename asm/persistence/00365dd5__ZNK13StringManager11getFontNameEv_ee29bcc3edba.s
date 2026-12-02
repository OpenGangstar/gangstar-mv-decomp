/* _ZNK13StringManager11getFontNameEv
 * StringManager::getFontName() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60388
 * Address: 0x00365dd5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60388
 * Status: analysis listing
 */

00365dd4 <_ZNK13StringManager11getFontNameEv>:
  365dd4:	4b0a      	ldr	r3, [pc, #40]	(365e00 <_ZNK13StringManager11getFontNameEv+0x2c>)
  365dd6:	6842      	ldr	r2, [r0, #4]
  365dd8:	447b      	add	r3, pc
  365dda:	2a05      	cmp	r2, #5
  365ddc:	d006      	beq.n	365dec <_ZNK13StringManager11getFontNameEv+0x18>
  365dde:	2a06      	cmp	r2, #6
  365de0:	d007      	beq.n	365df2 <_ZNK13StringManager11getFontNameEv+0x1e>
  365de2:	2a07      	cmp	r2, #7
  365de4:	d008      	beq.n	365df8 <_ZNK13StringManager11getFontNameEv+0x24>
  365de6:	4807      	ldr	r0, [pc, #28]	(365e04 <_ZNK13StringManager11getFontNameEv+0x30>)
  365de8:	1818      	adds	r0, r3, r0
  365dea:	4770      	bx	lr
  365dec:	4806      	ldr	r0, [pc, #24]	(365e08 <_ZNK13StringManager11getFontNameEv+0x34>)
  365dee:	1818      	adds	r0, r3, r0
  365df0:	e7fb      	b.n	365dea <_ZNK13StringManager11getFontNameEv+0x16>
  365df2:	4806      	ldr	r0, [pc, #24]	(365e0c <_ZNK13StringManager11getFontNameEv+0x38>)
  365df4:	1818      	adds	r0, r3, r0
  365df6:	e7f8      	b.n	365dea <_ZNK13StringManager11getFontNameEv+0x16>
  365df8:	4805      	ldr	r0, [pc, #20]	(365e10 <_ZNK13StringManager11getFontNameEv+0x3c>)
  365dfa:	1818      	adds	r0, r3, r0
  365dfc:	e7f5      	b.n	365dea <_ZNK13StringManager11getFontNameEv+0x16>
  365dfe:	46c0      	nop			(mov r8, r8)
  365e00:	0030ddac 	.word	0x0030ddac
  365e04:	fff5114c 	.word	0xfff5114c
  365e08:	fff51128 	.word	0xfff51128
  365e0c:	fff5113c 	.word	0xfff5113c
  365e10:	fff5115c 	.word	0xfff5115c
