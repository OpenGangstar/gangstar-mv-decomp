/* _ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_
 * Character::showBloodSplash(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61275
 * Address: 0x0030fd5d  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61275
 * Status: analysis listing
 */

0030fd5c <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_>:
  30fd5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fd5e:	4647      	mov	r7, r8
  30fd60:	b480      	push	{r7}
  30fd62:	4c21      	ldr	r4, [pc, #132]	(30fde8 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x8c>)
  30fd64:	4b21      	ldr	r3, [pc, #132]	(30fdec <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x90>)
  30fd66:	b082      	sub	sp, #8
  30fd68:	447c      	add	r4, pc
  30fd6a:	58e3      	ldr	r3, [r4, r3]
  30fd6c:	1c0f      	adds	r7, r1, #0
  30fd6e:	781b      	ldrb	r3, [r3, #0]
  30fd70:	2b00      	cmp	r3, #0
  30fd72:	d01d      	beq.n	30fdb0 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x54>
  30fd74:	4b1e      	ldr	r3, [pc, #120]	(30fdf0 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x94>)
  30fd76:	58e6      	ldr	r6, [r4, r3]
  30fd78:	4698      	mov	r8, r3
  30fd7a:	6835      	ldr	r5, [r6, #0]
  30fd7c:	2d00      	cmp	r5, #0
  30fd7e:	d01b      	beq.n	30fdb8 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x5c>
  30fd80:	682b      	ldr	r3, [r5, #0]
  30fd82:	1c28      	adds	r0, r5, #0
  30fd84:	2101      	movs	r1, #1
  30fd86:	6c9b      	ldr	r3, [r3, #72]
  30fd88:	4798      	blx	r3
  30fd8a:	4643      	mov	r3, r8
  30fd8c:	58e4      	ldr	r4, [r4, r3]
  30fd8e:	23a4      	movs	r3, #164
  30fd90:	1c39      	adds	r1, r7, #0
  30fd92:	6820      	ldr	r0, [r4, #0]
  30fd94:	6802      	ldr	r2, [r0, #0]
  30fd96:	58d3      	ldr	r3, [r2, r3]
  30fd98:	4798      	blx	r3
  30fd9a:	6820      	ldr	r0, [r4, #0]
  30fd9c:	23b8      	movs	r3, #184
  30fd9e:	2101      	movs	r1, #1
  30fda0:	6802      	ldr	r2, [r0, #0]
  30fda2:	58d3      	ldr	r3, [r2, r3]
  30fda4:	4798      	blx	r3
  30fda6:	6820      	ldr	r0, [r4, #0]
  30fda8:	2100      	movs	r1, #0
  30fdaa:	2201      	movs	r2, #1
  30fdac:	f7fe fbb8 	bl	30e520 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb>
  30fdb0:	b002      	add	sp, #8
  30fdb2:	bc04      	pop	{r2}
  30fdb4:	4690      	mov	r8, r2
  30fdb6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30fdb8:	f7a3 fdb6 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  30fdbc:	4b0d      	ldr	r3, [pc, #52]	(30fdf4 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x98>)
  30fdbe:	2200      	movs	r2, #0
  30fdc0:	58e3      	ldr	r3, [r4, r3]
  30fdc2:	6819      	ldr	r1, [r3, #0]
  30fdc4:	2300      	movs	r3, #0
  30fdc6:	9500      	str	r5, [sp, #0]
  30fdc8:	f7a4 f8ca 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  30fdcc:	6030      	str	r0, [r6, #0]
  30fdce:	f772 fb1b 	bl	282408 <_ZN11Application11GetInstanceEv>
  30fdd2:	4b09      	ldr	r3, [pc, #36]	(30fdf8 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x9c>)
  30fdd4:	6831      	ldr	r1, [r6, #0]
  30fdd6:	58c3      	ldr	r3, [r0, r3]
  30fdd8:	69db      	ldr	r3, [r3, #28]
  30fdda:	6858      	ldr	r0, [r3, #4]
  30fddc:	6803      	ldr	r3, [r0, #0]
  30fdde:	6ddb      	ldr	r3, [r3, #92]
  30fde0:	4798      	blx	r3
  30fde2:	6835      	ldr	r5, [r6, #0]
  30fde4:	e7cc      	b.n	30fd80 <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_+0x24>
  30fde6:	46c0      	nop			(mov r8, r8)
  30fde8:	00363e1c 	.word	0x00363e1c
  30fdec:	000022a8 	.word	0x000022a8
  30fdf0:	00001ff4 	.word	0x00001ff4
  30fdf4:	00002a98 	.word	0x00002a98
  30fdf8:	000179bc 	.word	0x000179bc
