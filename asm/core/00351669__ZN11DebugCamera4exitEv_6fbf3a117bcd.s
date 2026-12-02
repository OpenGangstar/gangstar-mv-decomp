/* _ZN11DebugCamera4exitEv
 * DebugCamera::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70238
 * Address: 0x00351669  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70238
 * Status: analysis listing
 */

00351668 <_ZN11DebugCamera4exitEv>:
  351668:	b570      	push	{r4, r5, r6, lr}
  35166a:	4c0c      	ldr	r4, [pc, #48]	(35169c <_ZN11DebugCamera4exitEv+0x34>)
  35166c:	4b0c      	ldr	r3, [pc, #48]	(3516a0 <_ZN11DebugCamera4exitEv+0x38>)
  35166e:	1c05      	adds	r5, r0, #0
  351670:	447c      	add	r4, pc
  351672:	58e3      	ldr	r3, [r4, r3]
  351674:	6818      	ldr	r0, [r3, #0]
  351676:	f764 f829 	bl	2b56cc <_ZN11CHudManager4showEv>
  35167a:	f7ff fbf7 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  35167e:	4909      	ldr	r1, [pc, #36]	(3516a4 <_ZN11DebugCamera4exitEv+0x3c>)
  351680:	f7fe fdee 	bl	350260 <_ZN13CameraManager6setFOVEf>
  351684:	2200      	movs	r2, #0
  351686:	2320      	movs	r3, #32
  351688:	54ea      	strb	r2, [r5, r3]
  35168a:	4b07      	ldr	r3, [pc, #28]	(3516a8 <_ZN11DebugCamera4exitEv+0x40>)
  35168c:	2100      	movs	r1, #0
  35168e:	58e3      	ldr	r3, [r4, r3]
  351690:	6818      	ldr	r0, [r3, #0]
  351692:	6803      	ldr	r3, [r0, #0]
  351694:	6b5b      	ldr	r3, [r3, #52]
  351696:	4798      	blx	r3
  351698:	bd70      	pop	{r4, r5, r6, pc}
  35169a:	46c0      	nop			(mov r8, r8)
  35169c:	00322514 	.word	0x00322514
  3516a0:	000034a4 	.word	0x000034a4
  3516a4:	42480000 	.word	0x42480000
  3516a8:	00002844 	.word	0x00002844
