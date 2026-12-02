/* _Z11seekWrapperPviN3vox17VoxFileSeekOriginE
 * seekWrapper(void*, int, vox::VoxFileSeekOrigin)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65881
 * Address: 0x00283681  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:seekWrapper; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65881
 * Status: analysis listing
 */

00283680 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE>:
  283680:	b570      	push	{r4, r5, r6, lr}
  283682:	1c04      	adds	r4, r0, #0
  283684:	2a01      	cmp	r2, #1
  283686:	d015      	beq.n	2836b4 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x34>
  283688:	2a02      	cmp	r2, #2
  28368a:	d00a      	beq.n	2836a2 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x22>
  28368c:	2a00      	cmp	r2, #0
  28368e:	d004      	beq.n	28369a <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x1a>
  283690:	6803      	ldr	r3, [r0, #0]
  283692:	2200      	movs	r2, #0
  283694:	699b      	ldr	r3, [r3, #24]
  283696:	4798      	blx	r3
  283698:	bd70      	pop	{r4, r5, r6, pc}
  28369a:	6803      	ldr	r3, [r0, #0]
  28369c:	699b      	ldr	r3, [r3, #24]
  28369e:	4798      	blx	r3
  2836a0:	e7fa      	b.n	283698 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x18>
  2836a2:	6803      	ldr	r3, [r0, #0]
  2836a4:	699d      	ldr	r5, [r3, #24]
  2836a6:	6a1b      	ldr	r3, [r3, #32]
  2836a8:	4798      	blx	r3
  2836aa:	2200      	movs	r2, #0
  2836ac:	1c01      	adds	r1, r0, #0
  2836ae:	1c20      	adds	r0, r4, #0
  2836b0:	47a8      	blx	r5
  2836b2:	e7f1      	b.n	283698 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x18>
  2836b4:	6803      	ldr	r3, [r0, #0]
  2836b6:	2201      	movs	r2, #1
  2836b8:	699b      	ldr	r3, [r3, #24]
  2836ba:	4798      	blx	r3
  2836bc:	e7ec      	b.n	283698 <_Z11seekWrapperPviN3vox17VoxFileSeekOriginE+0x18>
