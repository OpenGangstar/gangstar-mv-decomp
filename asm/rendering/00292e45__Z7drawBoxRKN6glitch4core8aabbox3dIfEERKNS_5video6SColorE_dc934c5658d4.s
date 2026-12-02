/* _Z7drawBoxRKN6glitch4core8aabbox3dIfEERKNS_5video6SColorE
 * drawBox(glitch::core::aabbox3d<float> const&, glitch::video::SColor const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56412
 * Address: 0x00292e45  Size: 0x1d2
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:drawBox
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56412
 * Status: analysis listing
 */

00292e44 <_Z7drawBoxRKN6glitch4core8aabbox3dIfEERKNS_5video6SColorE>:
  292e44:	b5f0      	push	{r4, r5, r6, r7, lr}
  292e46:	465f      	mov	r7, fp
  292e48:	4656      	mov	r6, sl
  292e4a:	464d      	mov	r5, r9
  292e4c:	4644      	mov	r4, r8
  292e4e:	b4f0      	push	{r4, r5, r6, r7}
  292e50:	68c2      	ldr	r2, [r0, #12]
  292e52:	b09b      	sub	sp, #108
  292e54:	1c0c      	adds	r4, r1, #0
  292e56:	9217      	str	r2, [sp, #92]
  292e58:	6901      	ldr	r1, [r0, #16]
  292e5a:	9214      	str	r2, [sp, #80]
  292e5c:	4694      	mov	ip, r2
  292e5e:	6943      	ldr	r3, [r0, #20]
  292e60:	6802      	ldr	r2, [r0, #0]
  292e62:	ae17      	add	r6, sp, #92
  292e64:	af14      	add	r7, sp, #80
  292e66:	4688      	mov	r8, r1
  292e68:	6079      	str	r1, [r7, #4]
  292e6a:	6071      	str	r1, [r6, #4]
  292e6c:	60b3      	str	r3, [r6, #8]
  292e6e:	a911      	add	r1, sp, #68
  292e70:	9202      	str	r2, [sp, #8]
  292e72:	9211      	str	r2, [sp, #68]
  292e74:	4642      	mov	r2, r8
  292e76:	6885      	ldr	r5, [r0, #8]
  292e78:	604a      	str	r2, [r1, #4]
  292e7a:	9a02      	ldr	r2, [sp, #8]
  292e7c:	608d      	str	r5, [r1, #8]
  292e7e:	4689      	mov	r9, r1
  292e80:	920e      	str	r2, [sp, #56]
  292e82:	a90e      	add	r1, sp, #56
  292e84:	4642      	mov	r2, r8
  292e86:	604a      	str	r2, [r1, #4]
  292e88:	6842      	ldr	r2, [r0, #4]
  292e8a:	a80b      	add	r0, sp, #44
  292e8c:	6085      	str	r5, [r0, #8]
  292e8e:	4682      	mov	sl, r0
  292e90:	6042      	str	r2, [r0, #4]
  292e92:	a808      	add	r0, sp, #32
  292e94:	60bd      	str	r5, [r7, #8]
  292e96:	6085      	str	r5, [r0, #8]
  292e98:	4680      	mov	r8, r0
  292e9a:	ad05      	add	r5, sp, #20
  292e9c:	6042      	str	r2, [r0, #4]
  292e9e:	3818      	subs	r0, #24
  292ea0:	606a      	str	r2, [r5, #4]
  292ea2:	60ab      	str	r3, [r5, #8]
  292ea4:	608b      	str	r3, [r1, #8]
  292ea6:	6042      	str	r2, [r0, #4]
  292ea8:	6083      	str	r3, [r0, #8]
  292eaa:	7862      	ldrb	r2, [r4, #1]
  292eac:	7823      	ldrb	r3, [r4, #0]
  292eae:	468b      	mov	fp, r1
  292eb0:	0212      	lsls	r2, r2, #8
  292eb2:	431a      	orrs	r2, r3
  292eb4:	78a3      	ldrb	r3, [r4, #2]
  292eb6:	9902      	ldr	r1, [sp, #8]
  292eb8:	9001      	str	r0, [sp, #4]
  292eba:	041b      	lsls	r3, r3, #16
  292ebc:	431a      	orrs	r2, r3
  292ebe:	78e3      	ldrb	r3, [r4, #3]
  292ec0:	910b      	str	r1, [sp, #44]
  292ec2:	4661      	mov	r1, ip
  292ec4:	061b      	lsls	r3, r3, #24
  292ec6:	1c30      	adds	r0, r6, #0
  292ec8:	9108      	str	r1, [sp, #32]
  292eca:	9105      	str	r1, [sp, #20]
  292ecc:	431a      	orrs	r2, r3
  292ece:	1c39      	adds	r1, r7, #0
  292ed0:	f7ff fc44 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292ed4:	7862      	ldrb	r2, [r4, #1]
  292ed6:	7823      	ldrb	r3, [r4, #0]
  292ed8:	1c38      	adds	r0, r7, #0
  292eda:	0212      	lsls	r2, r2, #8
  292edc:	431a      	orrs	r2, r3
  292ede:	78a3      	ldrb	r3, [r4, #2]
  292ee0:	4649      	mov	r1, r9
  292ee2:	041b      	lsls	r3, r3, #16
  292ee4:	431a      	orrs	r2, r3
  292ee6:	78e3      	ldrb	r3, [r4, #3]
  292ee8:	061b      	lsls	r3, r3, #24
  292eea:	431a      	orrs	r2, r3
  292eec:	f7ff fc36 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292ef0:	7862      	ldrb	r2, [r4, #1]
  292ef2:	7823      	ldrb	r3, [r4, #0]
  292ef4:	4648      	mov	r0, r9
  292ef6:	0212      	lsls	r2, r2, #8
  292ef8:	431a      	orrs	r2, r3
  292efa:	78a3      	ldrb	r3, [r4, #2]
  292efc:	4659      	mov	r1, fp
  292efe:	041b      	lsls	r3, r3, #16
  292f00:	431a      	orrs	r2, r3
  292f02:	78e3      	ldrb	r3, [r4, #3]
  292f04:	061b      	lsls	r3, r3, #24
  292f06:	431a      	orrs	r2, r3
  292f08:	f7ff fc28 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f0c:	7862      	ldrb	r2, [r4, #1]
  292f0e:	7823      	ldrb	r3, [r4, #0]
  292f10:	4658      	mov	r0, fp
  292f12:	0212      	lsls	r2, r2, #8
  292f14:	431a      	orrs	r2, r3
  292f16:	78a3      	ldrb	r3, [r4, #2]
  292f18:	1c31      	adds	r1, r6, #0
  292f1a:	041b      	lsls	r3, r3, #16
  292f1c:	431a      	orrs	r2, r3
  292f1e:	78e3      	ldrb	r3, [r4, #3]
  292f20:	061b      	lsls	r3, r3, #24
  292f22:	431a      	orrs	r2, r3
  292f24:	f7ff fc1a 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f28:	7862      	ldrb	r2, [r4, #1]
  292f2a:	7823      	ldrb	r3, [r4, #0]
  292f2c:	4650      	mov	r0, sl
  292f2e:	0212      	lsls	r2, r2, #8
  292f30:	431a      	orrs	r2, r3
  292f32:	78a3      	ldrb	r3, [r4, #2]
  292f34:	4641      	mov	r1, r8
  292f36:	041b      	lsls	r3, r3, #16
  292f38:	431a      	orrs	r2, r3
  292f3a:	78e3      	ldrb	r3, [r4, #3]
  292f3c:	061b      	lsls	r3, r3, #24
  292f3e:	431a      	orrs	r2, r3
  292f40:	f7ff fc0c 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f44:	7862      	ldrb	r2, [r4, #1]
  292f46:	7823      	ldrb	r3, [r4, #0]
  292f48:	4640      	mov	r0, r8
  292f4a:	0212      	lsls	r2, r2, #8
  292f4c:	431a      	orrs	r2, r3
  292f4e:	78a3      	ldrb	r3, [r4, #2]
  292f50:	1c29      	adds	r1, r5, #0
  292f52:	041b      	lsls	r3, r3, #16
  292f54:	431a      	orrs	r2, r3
  292f56:	78e3      	ldrb	r3, [r4, #3]
  292f58:	061b      	lsls	r3, r3, #24
  292f5a:	431a      	orrs	r2, r3
  292f5c:	f7ff fbfe 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f60:	7862      	ldrb	r2, [r4, #1]
  292f62:	7823      	ldrb	r3, [r4, #0]
  292f64:	1c28      	adds	r0, r5, #0
  292f66:	0212      	lsls	r2, r2, #8
  292f68:	431a      	orrs	r2, r3
  292f6a:	78a3      	ldrb	r3, [r4, #2]
  292f6c:	9901      	ldr	r1, [sp, #4]
  292f6e:	041b      	lsls	r3, r3, #16
  292f70:	431a      	orrs	r2, r3
  292f72:	78e3      	ldrb	r3, [r4, #3]
  292f74:	061b      	lsls	r3, r3, #24
  292f76:	431a      	orrs	r2, r3
  292f78:	f7ff fbf0 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f7c:	7862      	ldrb	r2, [r4, #1]
  292f7e:	7823      	ldrb	r3, [r4, #0]
  292f80:	4651      	mov	r1, sl
  292f82:	0212      	lsls	r2, r2, #8
  292f84:	431a      	orrs	r2, r3
  292f86:	78a3      	ldrb	r3, [r4, #2]
  292f88:	9801      	ldr	r0, [sp, #4]
  292f8a:	041b      	lsls	r3, r3, #16
  292f8c:	431a      	orrs	r2, r3
  292f8e:	78e3      	ldrb	r3, [r4, #3]
  292f90:	061b      	lsls	r3, r3, #24
  292f92:	431a      	orrs	r2, r3
  292f94:	f7ff fbe2 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292f98:	7862      	ldrb	r2, [r4, #1]
  292f9a:	7823      	ldrb	r3, [r4, #0]
  292f9c:	1c30      	adds	r0, r6, #0
  292f9e:	0212      	lsls	r2, r2, #8
  292fa0:	431a      	orrs	r2, r3
  292fa2:	78a3      	ldrb	r3, [r4, #2]
  292fa4:	1c29      	adds	r1, r5, #0
  292fa6:	041b      	lsls	r3, r3, #16
  292fa8:	431a      	orrs	r2, r3
  292faa:	78e3      	ldrb	r3, [r4, #3]
  292fac:	061b      	lsls	r3, r3, #24
  292fae:	431a      	orrs	r2, r3
  292fb0:	f7ff fbd4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292fb4:	7862      	ldrb	r2, [r4, #1]
  292fb6:	7823      	ldrb	r3, [r4, #0]
  292fb8:	1c38      	adds	r0, r7, #0
  292fba:	0212      	lsls	r2, r2, #8
  292fbc:	431a      	orrs	r2, r3
  292fbe:	78a3      	ldrb	r3, [r4, #2]
  292fc0:	4641      	mov	r1, r8
  292fc2:	041b      	lsls	r3, r3, #16
  292fc4:	431a      	orrs	r2, r3
  292fc6:	78e3      	ldrb	r3, [r4, #3]
  292fc8:	061b      	lsls	r3, r3, #24
  292fca:	431a      	orrs	r2, r3
  292fcc:	f7ff fbc6 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292fd0:	7862      	ldrb	r2, [r4, #1]
  292fd2:	7823      	ldrb	r3, [r4, #0]
  292fd4:	4650      	mov	r0, sl
  292fd6:	0212      	lsls	r2, r2, #8
  292fd8:	431a      	orrs	r2, r3
  292fda:	78a3      	ldrb	r3, [r4, #2]
  292fdc:	4649      	mov	r1, r9
  292fde:	041b      	lsls	r3, r3, #16
  292fe0:	431a      	orrs	r2, r3
  292fe2:	78e3      	ldrb	r3, [r4, #3]
  292fe4:	061b      	lsls	r3, r3, #24
  292fe6:	431a      	orrs	r2, r3
  292fe8:	f7ff fbb8 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292fec:	7862      	ldrb	r2, [r4, #1]
  292fee:	7823      	ldrb	r3, [r4, #0]
  292ff0:	4658      	mov	r0, fp
  292ff2:	0212      	lsls	r2, r2, #8
  292ff4:	431a      	orrs	r2, r3
  292ff6:	78a3      	ldrb	r3, [r4, #2]
  292ff8:	9901      	ldr	r1, [sp, #4]
  292ffa:	041b      	lsls	r3, r3, #16
  292ffc:	431a      	orrs	r2, r3
  292ffe:	78e3      	ldrb	r3, [r4, #3]
  293000:	061b      	lsls	r3, r3, #24
  293002:	431a      	orrs	r2, r3
  293004:	f7ff fbaa 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  293008:	b01b      	add	sp, #108
  29300a:	bc3c      	pop	{r2, r3, r4, r5}
  29300c:	4690      	mov	r8, r2
  29300e:	4699      	mov	r9, r3
  293010:	46a2      	mov	sl, r4
  293012:	46ab      	mov	fp, r5
  293014:	bdf0      	pop	{r4, r5, r6, r7, pc}
