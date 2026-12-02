/* _ZN12MetroManager9MetroPath4initEv
 * MetroManager::MetroPath::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68616
 * Address: 0x00323d2d  Size: 0x12e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MetroManager
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68616
 * Status: analysis listing
 */

00323d2c <_ZN12MetroManager9MetroPath4initEv>:
  323d2c:	b5f0      	push	{r4, r5, r6, r7, lr}
  323d2e:	4657      	mov	r7, sl
  323d30:	4646      	mov	r6, r8
  323d32:	b4c0      	push	{r6, r7}
  323d34:	b09d      	sub	sp, #116
  323d36:	ae18      	add	r6, sp, #96
  323d38:	2500      	movs	r5, #0
  323d3a:	9518      	str	r5, [sp, #96]
  323d3c:	6075      	str	r5, [r6, #4]
  323d3e:	60b5      	str	r5, [r6, #8]
  323d40:	1c04      	adds	r4, r0, #0
  323d42:	2100      	movs	r1, #0
  323d44:	1c32      	adds	r2, r6, #0
  323d46:	6840      	ldr	r0, [r0, #4]
  323d48:	f003 f826 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323d4c:	6820      	ldr	r0, [r4, #0]
  323d4e:	1c31      	adds	r1, r6, #0
  323d50:	6803      	ldr	r3, [r0, #0]
  323d52:	6edb      	ldr	r3, [r3, #108]
  323d54:	4798      	blx	r3
  323d56:	2301      	movs	r3, #1
  323d58:	6820      	ldr	r0, [r4, #0]
  323d5a:	60a3      	str	r3, [r4, #8]
  323d5c:	2300      	movs	r3, #0
  323d5e:	63e3      	str	r3, [r4, #60]
  323d60:	6803      	ldr	r3, [r0, #0]
  323d62:	6fdb      	ldr	r3, [r3, #124]
  323d64:	4798      	blx	r3
  323d66:	2800      	cmp	r0, #0
  323d68:	d06e      	beq.n	323e48 <_ZN12MetroManager9MetroPath4initEv+0x11c>
  323d6a:	af15      	add	r7, sp, #84
  323d6c:	ab0f      	add	r3, sp, #60
  323d6e:	607d      	str	r5, [r7, #4]
  323d70:	60bd      	str	r5, [r7, #8]
  323d72:	605d      	str	r5, [r3, #4]
  323d74:	609d      	str	r5, [r3, #8]
  323d76:	ae12      	add	r6, sp, #72
  323d78:	1c3a      	adds	r2, r7, #0
  323d7a:	6be1      	ldr	r1, [r4, #60]
  323d7c:	6860      	ldr	r0, [r4, #4]
  323d7e:	4698      	mov	r8, r3
  323d80:	9515      	str	r5, [sp, #84]
  323d82:	9512      	str	r5, [sp, #72]
  323d84:	6075      	str	r5, [r6, #4]
  323d86:	60b5      	str	r5, [r6, #8]
  323d88:	950f      	str	r5, [sp, #60]
  323d8a:	f003 f805 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323d8e:	6be3      	ldr	r3, [r4, #60]
  323d90:	68a1      	ldr	r1, [r4, #8]
  323d92:	1c32      	adds	r2, r6, #0
  323d94:	6860      	ldr	r0, [r4, #4]
  323d96:	18c9      	adds	r1, r1, r3
  323d98:	f002 fffe 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323d9c:	9b15      	ldr	r3, [sp, #84]
  323d9e:	466d      	mov	r5, sp
  323da0:	9300      	str	r3, [sp, #0]
  323da2:	687b      	ldr	r3, [r7, #4]
  323da4:	606b      	str	r3, [r5, #4]
  323da6:	68bb      	ldr	r3, [r7, #8]
  323da8:	af09      	add	r7, sp, #36
  323daa:	60ab      	str	r3, [r5, #8]
  323dac:	9b12      	ldr	r3, [sp, #72]
  323dae:	60eb      	str	r3, [r5, #12]
  323db0:	6873      	ldr	r3, [r6, #4]
  323db2:	612b      	str	r3, [r5, #16]
  323db4:	68b3      	ldr	r3, [r6, #8]
  323db6:	616b      	str	r3, [r5, #20]
  323db8:	6821      	ldr	r1, [r4, #0]
  323dba:	ab0c      	add	r3, sp, #48
  323dbc:	469a      	mov	sl, r3
  323dbe:	680b      	ldr	r3, [r1, #0]
  323dc0:	4650      	mov	r0, sl
  323dc2:	6ddb      	ldr	r3, [r3, #92]
  323dc4:	4798      	blx	r3
  323dc6:	1c38      	adds	r0, r7, #0
  323dc8:	4669      	mov	r1, sp
  323dca:	4652      	mov	r2, sl
  323dcc:	f778 fc34 	bl	29c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>
  323dd0:	687d      	ldr	r5, [r7, #4]
  323dd2:	68bf      	ldr	r7, [r7, #8]
  323dd4:	9809      	ldr	r0, [sp, #36]
  323dd6:	4643      	mov	r3, r8
  323dd8:	605d      	str	r5, [r3, #4]
  323dda:	609f      	str	r7, [r3, #8]
  323ddc:	9912      	ldr	r1, [sp, #72]
  323dde:	900f      	str	r0, [sp, #60]
  323de0:	f75a ebce 	blx	27e580 <_stack+0x1fe580>
  323de4:	2800      	cmp	r0, #0
  323de6:	d00b      	beq.n	323e00 <_ZN12MetroManager9MetroPath4initEv+0xd4>
  323de8:	1c28      	adds	r0, r5, #0
  323dea:	6871      	ldr	r1, [r6, #4]
  323dec:	f75a ebc8 	blx	27e580 <_stack+0x1fe580>
  323df0:	2800      	cmp	r0, #0
  323df2:	d005      	beq.n	323e00 <_ZN12MetroManager9MetroPath4initEv+0xd4>
  323df4:	1c38      	adds	r0, r7, #0
  323df6:	68b1      	ldr	r1, [r6, #8]
  323df8:	f75a ebc2 	blx	27e580 <_stack+0x1fe580>
  323dfc:	2800      	cmp	r0, #0
  323dfe:	d128      	bne.n	323e52 <_ZN12MetroManager9MetroPath4initEv+0x126>
  323e00:	68a2      	ldr	r2, [r4, #8]
  323e02:	6be3      	ldr	r3, [r4, #60]
  323e04:	1c21      	adds	r1, r4, #0
  323e06:	313c      	adds	r1, #60
  323e08:	18d3      	adds	r3, r2, r3
  323e0a:	1c20      	adds	r0, r4, #0
  323e0c:	aa1b      	add	r2, sp, #108
  323e0e:	931b      	str	r3, [sp, #108]
  323e10:	f7ff fca0 	bl	323754 <_ZN12MetroManager9MetroPath14updateVelocityERKjS2_>
  323e14:	6820      	ldr	r0, [r4, #0]
  323e16:	23dc      	movs	r3, #220
  323e18:	4641      	mov	r1, r8
  323e1a:	6802      	ldr	r2, [r0, #0]
  323e1c:	58d3      	ldr	r3, [r2, r3]
  323e1e:	4642      	mov	r2, r8
  323e20:	4798      	blx	r3
  323e22:	6be3      	ldr	r3, [r4, #60]
  323e24:	68a1      	ldr	r1, [r4, #8]
  323e26:	1c32      	adds	r2, r6, #0
  323e28:	6860      	ldr	r0, [r4, #4]
  323e2a:	18c9      	adds	r1, r1, r3
  323e2c:	f002 ffb4 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  323e30:	6820      	ldr	r0, [r4, #0]
  323e32:	23d4      	movs	r3, #212
  323e34:	a906      	add	r1, sp, #24
  323e36:	6802      	ldr	r2, [r0, #0]
  323e38:	58d3      	ldr	r3, [r2, r3]
  323e3a:	9a12      	ldr	r2, [sp, #72]
  323e3c:	9206      	str	r2, [sp, #24]
  323e3e:	6872      	ldr	r2, [r6, #4]
  323e40:	604a      	str	r2, [r1, #4]
  323e42:	68b2      	ldr	r2, [r6, #8]
  323e44:	608a      	str	r2, [r1, #8]
  323e46:	4798      	blx	r3
  323e48:	b01d      	add	sp, #116
  323e4a:	bc0c      	pop	{r2, r3}
  323e4c:	4690      	mov	r8, r2
  323e4e:	469a      	mov	sl, r3
  323e50:	bdf0      	pop	{r4, r5, r6, r7, pc}
  323e52:	1c20      	adds	r0, r4, #0
  323e54:	f7ff fd52 	bl	3238fc <_ZN12MetroManager9MetroPath10callibrateEv>
  323e58:	e7d2      	b.n	323e00 <_ZN12MetroManager9MetroPath4initEv+0xd4>
