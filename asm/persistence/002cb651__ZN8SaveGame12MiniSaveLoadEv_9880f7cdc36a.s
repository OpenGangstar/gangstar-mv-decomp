/* _ZN8SaveGame12MiniSaveLoadEv
 * SaveGame::MiniSaveLoad()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69688
 * Address: 0x002cb651  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69688
 * Status: analysis listing
 */

002cb650 <_ZN8SaveGame12MiniSaveLoadEv>:
  2cb650:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cb652:	4d1b      	ldr	r5, [pc, #108]	(2cb6c0 <_ZN8SaveGame12MiniSaveLoadEv+0x70>)
  2cb654:	4b1b      	ldr	r3, [pc, #108]	(2cb6c4 <_ZN8SaveGame12MiniSaveLoadEv+0x74>)
  2cb656:	272c      	movs	r7, #44
  2cb658:	447d      	add	r5, pc
  2cb65a:	58ec      	ldr	r4, [r5, r3]
  2cb65c:	2000      	movs	r0, #0
  2cb65e:	5de3      	ldrb	r3, [r4, r7]
  2cb660:	2b00      	cmp	r3, #0
  2cb662:	d02c      	beq.n	2cb6be <_ZN8SaveGame12MiniSaveLoadEv+0x6e>
  2cb664:	2601      	movs	r6, #1
  2cb666:	4276      	negs	r6, r6
  2cb668:	f03d fb8e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cb66c:	1c32      	adds	r2, r6, #0
  2cb66e:	2100      	movs	r1, #0
  2cb670:	1c33      	adds	r3, r6, #0
  2cb672:	f03c fa41 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  2cb676:	4b14      	ldr	r3, [pc, #80]	(2cb6c8 <_ZN8SaveGame12MiniSaveLoadEv+0x78>)
  2cb678:	58ed      	ldr	r5, [r5, r3]
  2cb67a:	6828      	ldr	r0, [r5, #0]
  2cb67c:	3004      	adds	r0, #4
  2cb67e:	f049 fdd1 	bl	315224 <_ZN9Character15reparentToWorldEv>
  2cb682:	682b      	ldr	r3, [r5, #0]
  2cb684:	1c21      	adds	r1, r4, #0
  2cb686:	1d18      	adds	r0, r3, #4
  2cb688:	685b      	ldr	r3, [r3, #4]
  2cb68a:	6edb      	ldr	r3, [r3, #108]
  2cb68c:	4798      	blx	r3
  2cb68e:	682b      	ldr	r3, [r5, #0]
  2cb690:	1c21      	adds	r1, r4, #0
  2cb692:	310c      	adds	r1, #12
  2cb694:	1d18      	adds	r0, r3, #4
  2cb696:	685b      	ldr	r3, [r3, #4]
  2cb698:	6f5b      	ldr	r3, [r3, #116]
  2cb69a:	4798      	blx	r3
  2cb69c:	6a63      	ldr	r3, [r4, #36]
  2cb69e:	6aa2      	ldr	r2, [r4, #40]
  2cb6a0:	605a      	str	r2, [r3, #4]
  2cb6a2:	6a63      	ldr	r3, [r4, #36]
  2cb6a4:	67de      	str	r6, [r3, #124]
  2cb6a6:	619e      	str	r6, [r3, #24]
  2cb6a8:	6aa1      	ldr	r1, [r4, #40]
  2cb6aa:	6a60      	ldr	r0, [r4, #36]
  2cb6ac:	f019 fdd2 	bl	2e5254 <_ZN7Mission11startSilentEi>
  2cb6b0:	69e3      	ldr	r3, [r4, #28]
  2cb6b2:	6a22      	ldr	r2, [r4, #32]
  2cb6b4:	609a      	str	r2, [r3, #8]
  2cb6b6:	69e0      	ldr	r0, [r4, #28]
  2cb6b8:	f01c fa92 	bl	2e7be0 <_ZN6Script3runEv>
  2cb6bc:	5de0      	ldrb	r0, [r4, r7]
  2cb6be:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cb6c0:	003a852c 	.word	0x003a852c
  2cb6c4:	00001ec4 	.word	0x00001ec4
  2cb6c8:	00002844 	.word	0x00002844
