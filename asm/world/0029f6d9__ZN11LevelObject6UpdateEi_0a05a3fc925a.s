/* _ZN11LevelObject6UpdateEi
 * LevelObject::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69015
 * Address: 0x0029f6d9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69015
 * Status: analysis listing
 */

0029f6d8 <_ZN11LevelObject6UpdateEi>:
  29f6d8:	b510      	push	{r4, lr}
  29f6da:	4b0e      	ldr	r3, [pc, #56]	(29f714 <_ZN11LevelObject6UpdateEi+0x3c>)
  29f6dc:	4a0e      	ldr	r2, [pc, #56]	(29f718 <_ZN11LevelObject6UpdateEi+0x40>)
  29f6de:	447b      	add	r3, pc
  29f6e0:	589a      	ldr	r2, [r3, r2]
  29f6e2:	2324      	movs	r3, #36
  29f6e4:	5cc3      	ldrb	r3, [r0, r3]
  29f6e6:	5cd3      	ldrb	r3, [r2, r3]
  29f6e8:	2bff      	cmp	r3, #255
  29f6ea:	d005      	beq.n	29f6f8 <_ZN11LevelObject6UpdateEi+0x20>
  29f6ec:	6903      	ldr	r3, [r0, #16]
  29f6ee:	2b00      	cmp	r3, #0
  29f6f0:	d007      	beq.n	29f702 <_ZN11LevelObject6UpdateEi+0x2a>
  29f6f2:	8883      	ldrh	r3, [r0, #4]
  29f6f4:	079a      	lsls	r2, r3, #30
  29f6f6:	d500      	bpl.n	29f6fa <_ZN11LevelObject6UpdateEi+0x22>
  29f6f8:	bd10      	pop	{r4, pc}
  29f6fa:	6803      	ldr	r3, [r0, #0]
  29f6fc:	685b      	ldr	r3, [r3, #4]
  29f6fe:	4798      	blx	r3
  29f700:	e7fa      	b.n	29f6f8 <_ZN11LevelObject6UpdateEi+0x20>
  29f702:	8883      	ldrh	r3, [r0, #4]
  29f704:	079a      	lsls	r2, r3, #30
  29f706:	d5f7      	bpl.n	29f6f8 <_ZN11LevelObject6UpdateEi+0x20>
  29f708:	6803      	ldr	r3, [r0, #0]
  29f70a:	2100      	movs	r1, #0
  29f70c:	2200      	movs	r2, #0
  29f70e:	681b      	ldr	r3, [r3, #0]
  29f710:	4798      	blx	r3
  29f712:	e7f1      	b.n	29f6f8 <_ZN11LevelObject6UpdateEi+0x20>
  29f714:	003d44a6 	.word	0x003d44a6
  29f718:	00001e74 	.word	0x00001e74
