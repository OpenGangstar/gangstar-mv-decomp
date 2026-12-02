/* _ZNK13CameraManager14isActiveCameraEi
 * CameraManager::isActiveCamera(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66114
 * Address: 0x003502ad  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66114
 * Status: analysis listing
 */

003502ac <_ZNK13CameraManager14isActiveCameraEi>:
  3502ac:	4b17      	ldr	r3, [pc, #92]	(35030c <_ZNK13CameraManager14isActiveCameraEi+0x60>)
  3502ae:	1c02      	adds	r2, r0, #0
  3502b0:	2000      	movs	r0, #0
  3502b2:	447b      	add	r3, pc
  3502b4:	2905      	cmp	r1, #5
  3502b6:	d80a      	bhi.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  3502b8:	4815      	ldr	r0, [pc, #84]	(350310 <_ZNK13CameraManager14isActiveCameraEi+0x64>)
  3502ba:	0089      	lsls	r1, r1, #2
  3502bc:	181b      	adds	r3, r3, r0
  3502be:	5859      	ldr	r1, [r3, r1]
  3502c0:	18cb      	adds	r3, r1, r3
  3502c2:	469f      	mov	pc, r3
  3502c4:	68d3      	ldr	r3, [r2, #12]
  3502c6:	6890      	ldr	r0, [r2, #8]
  3502c8:	1ac0      	subs	r0, r0, r3
  3502ca:	4243      	negs	r3, r0
  3502cc:	4158      	adcs	r0, r3
  3502ce:	4770      	bx	lr
  3502d0:	6993      	ldr	r3, [r2, #24]
  3502d2:	6890      	ldr	r0, [r2, #8]
  3502d4:	1ac0      	subs	r0, r0, r3
  3502d6:	4243      	negs	r3, r0
  3502d8:	4158      	adcs	r0, r3
  3502da:	e7f8      	b.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  3502dc:	69d3      	ldr	r3, [r2, #28]
  3502de:	6890      	ldr	r0, [r2, #8]
  3502e0:	1ac0      	subs	r0, r0, r3
  3502e2:	4243      	negs	r3, r0
  3502e4:	4158      	adcs	r0, r3
  3502e6:	e7f2      	b.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  3502e8:	6913      	ldr	r3, [r2, #16]
  3502ea:	6890      	ldr	r0, [r2, #8]
  3502ec:	1ac0      	subs	r0, r0, r3
  3502ee:	4243      	negs	r3, r0
  3502f0:	4158      	adcs	r0, r3
  3502f2:	e7ec      	b.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  3502f4:	6953      	ldr	r3, [r2, #20]
  3502f6:	6890      	ldr	r0, [r2, #8]
  3502f8:	1ac0      	subs	r0, r0, r3
  3502fa:	4243      	negs	r3, r0
  3502fc:	4158      	adcs	r0, r3
  3502fe:	e7e6      	b.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  350300:	6a13      	ldr	r3, [r2, #32]
  350302:	6890      	ldr	r0, [r2, #8]
  350304:	1ac0      	subs	r0, r0, r3
  350306:	4243      	negs	r3, r0
  350308:	4158      	adcs	r0, r3
  35030a:	e7e0      	b.n	3502ce <_ZNK13CameraManager14isActiveCameraEi+0x22>
  35030c:	003238d2 	.word	0x003238d2
  350310:	fff4efa8 	.word	0xfff4efa8
