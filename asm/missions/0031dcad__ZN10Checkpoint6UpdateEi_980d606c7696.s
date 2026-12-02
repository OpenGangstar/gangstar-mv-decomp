/* _ZN10Checkpoint6UpdateEi
 * Checkpoint::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66857
 * Address: 0x0031dcad  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66857
 * Status: analysis listing
 */

0031dcac <_ZN10Checkpoint6UpdateEi>:
  31dcac:	b5f0      	push	{r4, r5, r6, r7, lr}
  31dcae:	4657      	mov	r7, sl
  31dcb0:	4646      	mov	r6, r8
  31dcb2:	b4c0      	push	{r6, r7}
  31dcb4:	6803      	ldr	r3, [r0, #0]
  31dcb6:	b087      	sub	sp, #28
  31dcb8:	1c04      	adds	r4, r0, #0
  31dcba:	6ddb      	ldr	r3, [r3, #92]
  31dcbc:	a803      	add	r0, sp, #12
  31dcbe:	468a      	mov	sl, r1
  31dcc0:	1c21      	adds	r1, r4, #0
  31dcc2:	4798      	blx	r3
  31dcc4:	6823      	ldr	r3, [r4, #0]
  31dcc6:	1c21      	adds	r1, r4, #0
  31dcc8:	4668      	mov	r0, sp
  31dcca:	6ddb      	ldr	r3, [r3, #92]
  31dccc:	4798      	blx	r3
  31dcce:	f033 f8cd 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  31dcd2:	6800      	ldr	r0, [r0, #0]
  31dcd4:	23a0      	movs	r3, #160
  31dcd6:	466e      	mov	r6, sp
  31dcd8:	6802      	ldr	r2, [r0, #0]
  31dcda:	58d3      	ldr	r3, [r2, r3]
  31dcdc:	4798      	blx	r3
  31dcde:	1c05      	adds	r5, r0, #0
  31dce0:	6829      	ldr	r1, [r5, #0]
  31dce2:	9800      	ldr	r0, [sp, #0]
  31dce4:	f760 edde 	blx	27e8a4 <_stack+0x1fe8a4>
  31dce8:	6869      	ldr	r1, [r5, #4]
  31dcea:	1c07      	adds	r7, r0, #0
  31dcec:	6870      	ldr	r0, [r6, #4]
  31dcee:	f760 edda 	blx	27e8a4 <_stack+0x1fe8a4>
  31dcf2:	68a9      	ldr	r1, [r5, #8]
  31dcf4:	4680      	mov	r8, r0
  31dcf6:	68b0      	ldr	r0, [r6, #8]
  31dcf8:	f760 edd4 	blx	27e8a4 <_stack+0x1fe8a4>
  31dcfc:	1c39      	adds	r1, r7, #0
  31dcfe:	1c05      	adds	r5, r0, #0
  31dd00:	1c38      	adds	r0, r7, #0
  31dd02:	f761 ea44 	blx	27f18c <_stack+0x1ff18c>
  31dd06:	4641      	mov	r1, r8
  31dd08:	1c06      	adds	r6, r0, #0
  31dd0a:	4640      	mov	r0, r8
  31dd0c:	f761 ea3e 	blx	27f18c <_stack+0x1ff18c>
  31dd10:	1c01      	adds	r1, r0, #0
  31dd12:	1c30      	adds	r0, r6, #0
  31dd14:	f761 e962 	blx	27efdc <_stack+0x1fefdc>
  31dd18:	1c29      	adds	r1, r5, #0
  31dd1a:	1c06      	adds	r6, r0, #0
  31dd1c:	1c28      	adds	r0, r5, #0
  31dd1e:	f761 ea36 	blx	27f18c <_stack+0x1ff18c>
  31dd22:	1c01      	adds	r1, r0, #0
  31dd24:	1c30      	adds	r0, r6, #0
  31dd26:	f761 e95a 	blx	27efdc <_stack+0x1fefdc>
  31dd2a:	88a3      	ldrh	r3, [r4, #4]
  31dd2c:	079a      	lsls	r2, r3, #30
  31dd2e:	d412      	bmi.n	31dd56 <_ZN10Checkpoint6UpdateEi+0xaa>
  31dd30:	490e      	ldr	r1, [pc, #56]	(31dd6c <_ZN10Checkpoint6UpdateEi+0xc0>)
  31dd32:	f761 e84c 	blx	27edcc <_stack+0x1fedcc>
  31dd36:	2800      	cmp	r0, #0
  31dd38:	d004      	beq.n	31dd44 <_ZN10Checkpoint6UpdateEi+0x98>
  31dd3a:	6822      	ldr	r2, [r4, #0]
  31dd3c:	23d0      	movs	r3, #208
  31dd3e:	1c20      	adds	r0, r4, #0
  31dd40:	58d3      	ldr	r3, [r2, r3]
  31dd42:	4798      	blx	r3
  31dd44:	4651      	mov	r1, sl
  31dd46:	1c20      	adds	r0, r4, #0
  31dd48:	f781 fcc6 	bl	29f6d8 <_ZN11LevelObject6UpdateEi>
  31dd4c:	b007      	add	sp, #28
  31dd4e:	bc0c      	pop	{r2, r3}
  31dd50:	4690      	mov	r8, r2
  31dd52:	469a      	mov	sl, r3
  31dd54:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31dd56:	4905      	ldr	r1, [pc, #20]	(31dd6c <_ZN10Checkpoint6UpdateEi+0xc0>)
  31dd58:	f760 ed6e 	blx	27e838 <_stack+0x1fe838>
  31dd5c:	2800      	cmp	r0, #0
  31dd5e:	d0f1      	beq.n	31dd44 <_ZN10Checkpoint6UpdateEi+0x98>
  31dd60:	6822      	ldr	r2, [r4, #0]
  31dd62:	23d4      	movs	r3, #212
  31dd64:	1c20      	adds	r0, r4, #0
  31dd66:	58d3      	ldr	r3, [r2, r3]
  31dd68:	4798      	blx	r3
  31dd6a:	e7eb      	b.n	31dd44 <_ZN10Checkpoint6UpdateEi+0x98>
  31dd6c:	4cbebc20 	.word	0x4cbebc20
