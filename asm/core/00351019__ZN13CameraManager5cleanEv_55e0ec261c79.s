/* _ZN13CameraManager5cleanEv
 * CameraManager::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58698
 * Address: 0x00351019  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58698
 * Status: analysis listing
 */

00351018 <_ZN13CameraManager5cleanEv>:
  351018:	b570      	push	{r4, r5, r6, lr}
  35101a:	4b09      	ldr	r3, [pc, #36]	(351040 <_ZN13CameraManager5cleanEv+0x28>)
  35101c:	4a09      	ldr	r2, [pc, #36]	(351044 <_ZN13CameraManager5cleanEv+0x2c>)
  35101e:	447b      	add	r3, pc
  351020:	589d      	ldr	r5, [r3, r2]
  351022:	682c      	ldr	r4, [r5, #0]
  351024:	2c00      	cmp	r4, #0
  351026:	d009      	beq.n	35103c <_ZN13CameraManager5cleanEv+0x24>
  351028:	1c20      	adds	r0, r4, #0
  35102a:	f7ff fe0f 	bl	350c4c <_ZN13CameraManagerD1Ev>
  35102e:	1c20      	adds	r0, r4, #0
  351030:	f730 f9f8 	bl	281424 <_ZdlPv>
  351034:	2300      	movs	r3, #0
  351036:	602b      	str	r3, [r5, #0]
  351038:	f7ff f8f0 	bl	35021c <_ZN6Camera5cleanEv>
  35103c:	bd70      	pop	{r4, r5, r6, pc}
  35103e:	46c0      	nop			(mov r8, r8)
  351040:	00322b66 	.word	0x00322b66
  351044:	000005b4 	.word	0x000005b4
