/* _Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv
 * isCollisionSegment(CCustomBatchGridSceneNode*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71650
 * Address: 0x002cea25  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:isCollisionSegment; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71650
 * Status: analysis listing
 */

002cea24 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv>:
  2cea24:	2296      	movs	r2, #150
  2cea26:	0052      	lsls	r2, r2, #1
  2cea28:	5882      	ldr	r2, [r0, r2]
  2cea2a:	4b18      	ldr	r3, [pc, #96]	(2cea8c <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x68>)
  2cea2c:	6f10      	ldr	r0, [r2, #112]
  2cea2e:	6892      	ldr	r2, [r2, #8]
  2cea30:	447b      	add	r3, pc
  2cea32:	4341      	muls	r1, r0
  2cea34:	1851      	adds	r1, r2, r1
  2cea36:	6aca      	ldr	r2, [r1, #44]
  2cea38:	4915      	ldr	r1, [pc, #84]	(2cea90 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x6c>)
  2cea3a:	585b      	ldr	r3, [r3, r1]
  2cea3c:	781b      	ldrb	r3, [r3, #0]
  2cea3e:	2b00      	cmp	r3, #0
  2cea40:	d020      	beq.n	2cea84 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x60>
  2cea42:	2a00      	cmp	r2, #0
  2cea44:	d01e      	beq.n	2cea84 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x60>
  2cea46:	6853      	ldr	r3, [r2, #4]
  2cea48:	2b00      	cmp	r3, #0
  2cea4a:	d01b      	beq.n	2cea84 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x60>
  2cea4c:	6859      	ldr	r1, [r3, #4]
  2cea4e:	681b      	ldr	r3, [r3, #0]
  2cea50:	1acb      	subs	r3, r1, r3
  2cea52:	109b      	asrs	r3, r3, #2
  2cea54:	2b00      	cmp	r3, #0
  2cea56:	d115      	bne.n	2cea84 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x60>
  2cea58:	8812      	ldrh	r2, [r2, #0]
  2cea5a:	0412      	lsls	r2, r2, #16
  2cea5c:	1413      	asrs	r3, r2, #16
  2cea5e:	2b01      	cmp	r3, #1
  2cea60:	d012      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea62:	2b03      	cmp	r3, #3
  2cea64:	d010      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea66:	2b02      	cmp	r3, #2
  2cea68:	d00e      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea6a:	2b05      	cmp	r3, #5
  2cea6c:	d00c      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea6e:	2b04      	cmp	r3, #4
  2cea70:	d00a      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea72:	2b06      	cmp	r3, #6
  2cea74:	d008      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea76:	1c1a      	adds	r2, r3, #0
  2cea78:	2b09      	cmp	r3, #9
  2cea7a:	d005      	beq.n	2cea88 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x64>
  2cea7c:	3a0a      	subs	r2, #10
  2cea7e:	4250      	negs	r0, r2
  2cea80:	4150      	adcs	r0, r2
  2cea82:	e000      	b.n	2cea86 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x62>
  2cea84:	2000      	movs	r0, #0
  2cea86:	4770      	bx	lr
  2cea88:	2001      	movs	r0, #1
  2cea8a:	e7fc      	b.n	2cea86 <_Z18isCollisionSegmentP25CCustomBatchGridSceneNodePv+0x62>
  2cea8c:	003a5154 	.word	0x003a5154
  2cea90:	00001e90 	.word	0x00001e90
