/* _ZN10Helicopter12CreateWheelsEP13Box2DUserInfo
 * Helicopter::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62172
 * Address: 0x0033def1  Size: 0x13e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62172
 * Status: analysis listing
 */

0033def0 <_ZN10Helicopter12CreateWheelsEP13Box2DUserInfo>:
  33def0:	b5f0      	push	{r4, r5, r6, r7, lr}
  33def2:	465f      	mov	r7, fp
  33def4:	4656      	mov	r6, sl
  33def6:	464d      	mov	r5, r9
  33def8:	4644      	mov	r4, r8
  33defa:	b4f0      	push	{r4, r5, r6, r7}
  33defc:	2588      	movs	r5, #136
  33defe:	5946      	ldr	r6, [r0, r5]
  33df00:	b083      	sub	sp, #12
  33df02:	1c04      	adds	r4, r0, #0
  33df04:	6cb3      	ldr	r3, [r6, #72]
  33df06:	2b00      	cmp	r3, #0
  33df08:	d100      	bne.n	33df0c <_ZN10Helicopter12CreateWheelsEP13Box2DUserInfo+0x1c>
  33df0a:	e089      	b.n	33e020 <_ZN10Helicopter12CreateWheelsEP13Box2DUserInfo+0x130>
  33df0c:	6830      	ldr	r0, [r6, #0]
  33df0e:	22a0      	movs	r2, #160
  33df10:	4690      	mov	r8, r2
  33df12:	6803      	ldr	r3, [r0, #0]
  33df14:	2700      	movs	r7, #0
  33df16:	589b      	ldr	r3, [r3, r2]
  33df18:	4798      	blx	r3
  33df1a:	6883      	ldr	r3, [r0, #8]
  33df1c:	6801      	ldr	r1, [r0, #0]
  33df1e:	6842      	ldr	r2, [r0, #4]
  33df20:	6233      	str	r3, [r6, #32]
  33df22:	61b1      	str	r1, [r6, #24]
  33df24:	61f2      	str	r2, [r6, #28]
  33df26:	5963      	ldr	r3, [r4, r5]
  33df28:	4642      	mov	r2, r8
  33df2a:	621f      	str	r7, [r3, #32]
  33df2c:	5963      	ldr	r3, [r4, r5]
  33df2e:	6c98      	ldr	r0, [r3, #72]
  33df30:	1c1e      	adds	r6, r3, #0
  33df32:	3648      	adds	r6, #72
  33df34:	6803      	ldr	r3, [r0, #0]
  33df36:	589b      	ldr	r3, [r3, r2]
  33df38:	4798      	blx	r3
  33df3a:	6883      	ldr	r3, [r0, #8]
  33df3c:	6801      	ldr	r1, [r0, #0]
  33df3e:	6842      	ldr	r2, [r0, #4]
  33df40:	6233      	str	r3, [r6, #32]
  33df42:	61b1      	str	r1, [r6, #24]
  33df44:	61f2      	str	r2, [r6, #28]
  33df46:	5963      	ldr	r3, [r4, r5]
  33df48:	4642      	mov	r2, r8
  33df4a:	669f      	str	r7, [r3, #104]
  33df4c:	5966      	ldr	r6, [r4, r5]
  33df4e:	3690      	adds	r6, #144
  33df50:	6830      	ldr	r0, [r6, #0]
  33df52:	6803      	ldr	r3, [r0, #0]
  33df54:	589b      	ldr	r3, [r3, r2]
  33df56:	4798      	blx	r3
  33df58:	6883      	ldr	r3, [r0, #8]
  33df5a:	6801      	ldr	r1, [r0, #0]
  33df5c:	6842      	ldr	r2, [r0, #4]
  33df5e:	6233      	str	r3, [r6, #32]
  33df60:	61b1      	str	r1, [r6, #24]
  33df62:	61f2      	str	r2, [r6, #28]
  33df64:	5963      	ldr	r3, [r4, r5]
  33df66:	4642      	mov	r2, r8
  33df68:	3390      	adds	r3, #144
  33df6a:	621f      	str	r7, [r3, #32]
  33df6c:	5966      	ldr	r6, [r4, r5]
  33df6e:	36d8      	adds	r6, #216
  33df70:	6830      	ldr	r0, [r6, #0]
  33df72:	6803      	ldr	r3, [r0, #0]
  33df74:	589b      	ldr	r3, [r3, r2]
  33df76:	4798      	blx	r3
  33df78:	6842      	ldr	r2, [r0, #4]
  33df7a:	6801      	ldr	r1, [r0, #0]
  33df7c:	6883      	ldr	r3, [r0, #8]
  33df7e:	61f2      	str	r2, [r6, #28]
  33df80:	61b1      	str	r1, [r6, #24]
  33df82:	6233      	str	r3, [r6, #32]
  33df84:	5963      	ldr	r3, [r4, r5]
  33df86:	33d8      	adds	r3, #216
  33df88:	621f      	str	r7, [r3, #32]
  33df8a:	5965      	ldr	r5, [r4, r5]
  33df8c:	23d8      	movs	r3, #216
  33df8e:	195b      	adds	r3, r3, r5
  33df90:	4698      	mov	r8, r3
  33df92:	2384      	movs	r3, #132
  33df94:	58e0      	ldr	r0, [r4, r3]
  33df96:	f740 eefc 	blx	27ed90 <_stack+0x1fed90>
  33df9a:	1c01      	adds	r1, r0, #0
  33df9c:	20fe      	movs	r0, #254
  33df9e:	0580      	lsls	r0, r0, #22
  33dfa0:	f741 e888 	blx	27f0b4 <_stack+0x1ff0b4>
  33dfa4:	1c2e      	adds	r6, r5, #0
  33dfa6:	3648      	adds	r6, #72
  33dfa8:	1c2f      	adds	r7, r5, #0
  33dfaa:	4682      	mov	sl, r0
  33dfac:	69f1      	ldr	r1, [r6, #28]
  33dfae:	3790      	adds	r7, #144
  33dfb0:	69e8      	ldr	r0, [r5, #28]
  33dfb2:	f741 e814 	blx	27efdc <_stack+0x1fefdc>
  33dfb6:	69f9      	ldr	r1, [r7, #28]
  33dfb8:	f741 e810 	blx	27efdc <_stack+0x1fefdc>
  33dfbc:	4642      	mov	r2, r8
  33dfbe:	69d1      	ldr	r1, [r2, #28]
  33dfc0:	f741 e80c 	blx	27efdc <_stack+0x1fefdc>
  33dfc4:	4651      	mov	r1, sl
  33dfc6:	f741 e8e2 	blx	27f18c <_stack+0x1ff18c>
  33dfca:	6a31      	ldr	r1, [r6, #32]
  33dfcc:	4683      	mov	fp, r0
  33dfce:	6a28      	ldr	r0, [r5, #32]
  33dfd0:	f741 e804 	blx	27efdc <_stack+0x1fefdc>
  33dfd4:	6a39      	ldr	r1, [r7, #32]
  33dfd6:	f741 e802 	blx	27efdc <_stack+0x1fefdc>
  33dfda:	4643      	mov	r3, r8
  33dfdc:	6a19      	ldr	r1, [r3, #32]
  33dfde:	f740 effe 	blx	27efdc <_stack+0x1fefdc>
  33dfe2:	4651      	mov	r1, sl
  33dfe4:	f741 e8d2 	blx	27f18c <_stack+0x1ff18c>
  33dfe8:	228e      	movs	r2, #142
  33dfea:	9001      	str	r0, [sp, #4]
  33dfec:	0093      	lsls	r3, r2, #2
  33dfee:	69b1      	ldr	r1, [r6, #24]
  33dff0:	69a8      	ldr	r0, [r5, #24]
  33dff2:	4699      	mov	r9, r3
  33dff4:	f740 eff2 	blx	27efdc <_stack+0x1fefdc>
  33dff8:	69b9      	ldr	r1, [r7, #24]
  33dffa:	f740 eff0 	blx	27efdc <_stack+0x1fefdc>
  33dffe:	4642      	mov	r2, r8
  33e000:	6991      	ldr	r1, [r2, #24]
  33e002:	f740 efec 	blx	27efdc <_stack+0x1fefdc>
  33e006:	4651      	mov	r1, sl
  33e008:	f741 e8c0 	blx	27f18c <_stack+0x1ff18c>
  33e00c:	464b      	mov	r3, r9
  33e00e:	50e0      	str	r0, [r4, r3]
  33e010:	238f      	movs	r3, #143
  33e012:	009b      	lsls	r3, r3, #2
  33e014:	465a      	mov	r2, fp
  33e016:	50e2      	str	r2, [r4, r3]
  33e018:	9a01      	ldr	r2, [sp, #4]
  33e01a:	2390      	movs	r3, #144
  33e01c:	009b      	lsls	r3, r3, #2
  33e01e:	50e2      	str	r2, [r4, r3]
  33e020:	b003      	add	sp, #12
  33e022:	bc3c      	pop	{r2, r3, r4, r5}
  33e024:	4690      	mov	r8, r2
  33e026:	4699      	mov	r9, r3
  33e028:	46a2      	mov	sl, r4
  33e02a:	46ab      	mov	fp, r5
  33e02c:	bdf0      	pop	{r4, r5, r6, r7, pc}
