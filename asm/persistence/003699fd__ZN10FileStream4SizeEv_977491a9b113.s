/* _ZN10FileStream4SizeEv
 * FileStream::Size()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50967
 * Address: 0x003699fd  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileStream
 * Source file candidate: FileStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50967
 * Status: analysis listing
 */

003699fc <_ZN10FileStream4SizeEv>:
  3699fc:	b510      	push	{r4, lr}
  3699fe:	23ae      	movs	r3, #174
  369a00:	00db      	lsls	r3, r3, #3
  369a02:	58c2      	ldr	r2, [r0, r3]
  369a04:	2a00      	cmp	r2, #0
  369a06:	d004      	beq.n	369a12 <_ZN10FileStream4SizeEv+0x16>
  369a08:	6813      	ldr	r3, [r2, #0]
  369a0a:	1c10      	adds	r0, r2, #0
  369a0c:	6a1b      	ldr	r3, [r3, #32]
  369a0e:	4798      	blx	r3
  369a10:	bd10      	pop	{r4, pc}
  369a12:	3008      	adds	r0, #8
  369a14:	f1a9 fa1e 	bl	512e54 <_ZNK3glf10FileStream7GetSizeEv>
  369a18:	e7fa      	b.n	369a10 <_ZN10FileStream4SizeEv+0x14>
