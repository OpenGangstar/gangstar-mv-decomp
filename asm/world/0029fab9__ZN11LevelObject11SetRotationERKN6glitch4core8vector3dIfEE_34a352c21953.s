/* _ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE
 * LevelObject::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61233
 * Address: 0x0029fab9  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61233
 * Status: analysis listing
 */

0029fab8 <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE>:
  29fab8:	b5f0      	push	{r4, r5, r6, r7, lr}
  29faba:	4657      	mov	r7, sl
  29fabc:	4646      	mov	r6, r8
  29fabe:	b4c0      	push	{r6, r7}
  29fac0:	6904      	ldr	r4, [r0, #16]
  29fac2:	b085      	sub	sp, #20
  29fac4:	1c0d      	adds	r5, r1, #0
  29fac6:	2c00      	cmp	r4, #0
  29fac8:	d01a      	beq.n	29fb00 <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE+0x48>
  29faca:	6822      	ldr	r2, [r4, #0]
  29facc:	239c      	movs	r3, #156
  29face:	6808      	ldr	r0, [r1, #0]
  29fad0:	58d3      	ldr	r3, [r2, r3]
  29fad2:	490e      	ldr	r1, [pc, #56]	(29fb0c <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE+0x54>)
  29fad4:	469a      	mov	sl, r3
  29fad6:	f7df eb5a 	blx	27f18c <_stack+0x1ff18c>
  29fada:	490c      	ldr	r1, [pc, #48]	(29fb0c <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE+0x54>)
  29fadc:	1c07      	adds	r7, r0, #0
  29fade:	6868      	ldr	r0, [r5, #4]
  29fae0:	f7df eb54 	blx	27f18c <_stack+0x1ff18c>
  29fae4:	4909      	ldr	r1, [pc, #36]	(29fb0c <_ZN11LevelObject11SetRotationERKN6glitch4core8vector3dIfEE+0x54>)
  29fae6:	4680      	mov	r8, r0
  29fae8:	68a8      	ldr	r0, [r5, #8]
  29faea:	f7df eb50 	blx	27f18c <_stack+0x1ff18c>
  29faee:	1c39      	adds	r1, r7, #0
  29faf0:	1c03      	adds	r3, r0, #0
  29faf2:	4642      	mov	r2, r8
  29faf4:	4668      	mov	r0, sp
  29faf6:	f7ff ff17 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  29fafa:	1c20      	adds	r0, r4, #0
  29fafc:	4669      	mov	r1, sp
  29fafe:	47d0      	blx	sl
  29fb00:	b005      	add	sp, #20
  29fb02:	bc0c      	pop	{r2, r3}
  29fb04:	4690      	mov	r8, r2
  29fb06:	469a      	mov	sl, r3
  29fb08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  29fb0a:	46c0      	nop			(mov r8, r8)
  29fb0c:	3c8efa35 	.word	0x3c8efa35
