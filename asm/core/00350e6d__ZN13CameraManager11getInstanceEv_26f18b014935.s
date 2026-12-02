/* _ZN13CameraManager11getInstanceEv
 * CameraManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51220
 * Address: 0x00350e6d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51220
 * Status: analysis listing
 */

00350e6c <_ZN13CameraManager11getInstanceEv>:
  350e6c:	b530      	push	{r4, r5, lr}
  350e6e:	4b0e      	ldr	r3, [pc, #56]	(350ea8 <_ZN13CameraManager11getInstanceEv+0x3c>)
  350e70:	4a0e      	ldr	r2, [pc, #56]	(350eac <_ZN13CameraManager11getInstanceEv+0x40>)
  350e72:	b083      	sub	sp, #12
  350e74:	447b      	add	r3, pc
  350e76:	589d      	ldr	r5, [r3, r2]
  350e78:	682c      	ldr	r4, [r5, #0]
  350e7a:	2c00      	cmp	r4, #0
  350e7c:	d002      	beq.n	350e84 <_ZN13CameraManager11getInstanceEv+0x18>
  350e7e:	b003      	add	sp, #12
  350e80:	1c20      	adds	r0, r4, #0
  350e82:	bd30      	pop	{r4, r5, pc}
  350e84:	490a      	ldr	r1, [pc, #40]	(350eb0 <_ZN13CameraManager11getInstanceEv+0x44>)
  350e86:	221d      	movs	r2, #29
  350e88:	2090      	movs	r0, #144
  350e8a:	1859      	adds	r1, r3, r1
  350e8c:	2301      	movs	r3, #1
  350e8e:	f730 fb47 	bl	281520 <_Z11CustomAllocjPKcii>
  350e92:	2300      	movs	r3, #0
  350e94:	1c04      	adds	r4, r0, #0
  350e96:	9300      	str	r3, [sp, #0]
  350e98:	4906      	ldr	r1, [pc, #24]	(350eb4 <_ZN13CameraManager11getInstanceEv+0x48>)
  350e9a:	4a07      	ldr	r2, [pc, #28]	(350eb8 <_ZN13CameraManager11getInstanceEv+0x4c>)
  350e9c:	4b07      	ldr	r3, [pc, #28]	(350ebc <_ZN13CameraManager11getInstanceEv+0x50>)
  350e9e:	f7ff ff39 	bl	350d14 <_ZN13CameraManagerC1EfffP11LevelObject>
  350ea2:	602c      	str	r4, [r5, #0]
  350ea4:	e7eb      	b.n	350e7e <_ZN13CameraManager11getInstanceEv+0x12>
  350ea6:	46c0      	nop			(mov r8, r8)
  350ea8:	00322d10 	.word	0x00322d10
  350eac:	000005b4 	.word	0x000005b4
  350eb0:	fff4efd8 	.word	0xfff4efd8
  350eb4:	42480000 	.word	0x42480000
  350eb8:	45fa0000 	.word	0x45fa0000
  350ebc:	3f5f66f3 	.word	0x3f5f66f3
