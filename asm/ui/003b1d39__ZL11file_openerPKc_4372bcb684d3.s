/* _ZL11file_openerPKc
 * file_opener(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 20162
 * Address: 0x003b1d39  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:menufx.cpp
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: (20050, 'menufx.cpp')
 * Alias local source evidence: [(20050, 'menufx.cpp')]
 * Alias symbol indices: 20162
 * Status: analysis listing
 */

003b1d38 <_ZL11file_openerPKc>:
  3b1d38:	b570      	push	{r4, r5, r6, lr}
  3b1d3a:	1c06      	adds	r6, r0, #0
  3b1d3c:	2100      	movs	r1, #0
  3b1d3e:	2028      	movs	r0, #40
  3b1d40:	f7c5 fdc6 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b1d44:	4c04      	ldr	r4, [pc, #16]	(3b1d58 <_ZL11file_openerPKc+0x20>)
  3b1d46:	4a05      	ldr	r2, [pc, #20]	(3b1d5c <_ZL11file_openerPKc+0x24>)
  3b1d48:	1c05      	adds	r5, r0, #0
  3b1d4a:	447c      	add	r4, pc
  3b1d4c:	1c31      	adds	r1, r6, #0
  3b1d4e:	18a2      	adds	r2, r4, r2
  3b1d50:	f008 ff56 	bl	3bac00 <_ZN7gameswf7tu_fileC1EPKcS2_>
  3b1d54:	1c28      	adds	r0, r5, #0
  3b1d56:	bd70      	pop	{r4, r5, r6, pc}
  3b1d58:	002c1e3a 	.word	0x002c1e3a
  3b1d5c:	fff43cdc 	.word	0xfff43cdc
