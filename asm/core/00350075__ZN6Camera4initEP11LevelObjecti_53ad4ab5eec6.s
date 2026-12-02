/* _ZN6Camera4initEP11LevelObjecti
 * Camera::init(LevelObject*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57444
 * Address: 0x00350075  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57444
 * Status: analysis listing
 */

00350074 <_ZN6Camera4initEP11LevelObjecti>:
  350074:	b570      	push	{r4, r5, r6, lr}
  350076:	4b14      	ldr	r3, [pc, #80]	(3500c8 <_ZN6Camera4initEP11LevelObjecti+0x54>)
  350078:	4a14      	ldr	r2, [pc, #80]	(3500cc <_ZN6Camera4initEP11LevelObjecti+0x58>)
  35007a:	1c06      	adds	r6, r0, #0
  35007c:	447b      	add	r3, pc
  35007e:	589d      	ldr	r5, [r3, r2]
  350080:	6071      	str	r1, [r6, #4]
  350082:	b086      	sub	sp, #24
  350084:	6828      	ldr	r0, [r5, #0]
  350086:	1c0c      	adds	r4, r1, #0
  350088:	2800      	cmp	r0, #0
  35008a:	d01a      	beq.n	3500c2 <_ZN6Camera4initEP11LevelObjecti+0x4e>
  35008c:	2100      	movs	r1, #0
  35008e:	2200      	movs	r2, #0
  350090:	f753 fbd6 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  350094:	6873      	ldr	r3, [r6, #4]
  350096:	2b00      	cmp	r3, #0
  350098:	d013      	beq.n	3500c2 <_ZN6Camera4initEP11LevelObjecti+0x4e>
  35009a:	6828      	ldr	r0, [r5, #0]
  35009c:	2200      	movs	r2, #0
  35009e:	69a1      	ldr	r1, [r4, #24]
  3500a0:	2300      	movs	r3, #0
  3500a2:	f75d fa0d 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  3500a6:	6823      	ldr	r3, [r4, #0]
  3500a8:	682e      	ldr	r6, [r5, #0]
  3500aa:	ad03      	add	r5, sp, #12
  3500ac:	6ddb      	ldr	r3, [r3, #92]
  3500ae:	1c28      	adds	r0, r5, #0
  3500b0:	1c21      	adds	r1, r4, #0
  3500b2:	4798      	blx	r3
  3500b4:	2300      	movs	r3, #0
  3500b6:	1c30      	adds	r0, r6, #0
  3500b8:	1c29      	adds	r1, r5, #0
  3500ba:	4a05      	ldr	r2, [pc, #20]	(3500d0 <_ZN6Camera4initEP11LevelObjecti+0x5c>)
  3500bc:	9300      	str	r3, [sp, #0]
  3500be:	f75e fcb9 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  3500c2:	b006      	add	sp, #24
  3500c4:	bd70      	pop	{r4, r5, r6, pc}
  3500c6:	46c0      	nop			(mov r8, r8)
  3500c8:	00323b08 	.word	0x00323b08
  3500cc:	00000a24 	.word	0x00000a24
  3500d0:	41200000 	.word	0x41200000
