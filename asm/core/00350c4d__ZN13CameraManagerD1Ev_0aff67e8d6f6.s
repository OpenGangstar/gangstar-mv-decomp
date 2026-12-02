/* _ZN13CameraManagerD1Ev
 * CameraManager::~CameraManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52587
 * Address: 0x00350c4d  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52587
 * Status: analysis listing
 */

00350c4c <_ZN13CameraManagerD1Ev>:
  350c4c:	b570      	push	{r4, r5, r6, lr}
  350c4e:	68c5      	ldr	r5, [r0, #12]
  350c50:	1c04      	adds	r4, r0, #0
  350c52:	2d00      	cmp	r5, #0
  350c54:	d005      	beq.n	350c62 <_ZN13CameraManagerD1Ev+0x16>
  350c56:	1c28      	adds	r0, r5, #0
  350c58:	f002 f992 	bl	352f80 <_ZN12FollowCameraD1Ev>
  350c5c:	1c28      	adds	r0, r5, #0
  350c5e:	f730 fbe1 	bl	281424 <_ZdlPv>
  350c62:	6925      	ldr	r5, [r4, #16]
  350c64:	2d00      	cmp	r5, #0
  350c66:	d005      	beq.n	350c74 <_ZN13CameraManagerD1Ev+0x28>
  350c68:	1c28      	adds	r0, r5, #0
  350c6a:	f003 fd83 	bl	354774 <_ZN13VehicleCameraD1Ev>
  350c6e:	1c28      	adds	r0, r5, #0
  350c70:	f730 fbd8 	bl	281424 <_ZdlPv>
  350c74:	6965      	ldr	r5, [r4, #20]
  350c76:	2d00      	cmp	r5, #0
  350c78:	d005      	beq.n	350c86 <_ZN13CameraManagerD1Ev+0x3a>
  350c7a:	1c28      	adds	r0, r5, #0
  350c7c:	f001 fbfa 	bl	352474 <_ZN12FlyingCameraD1Ev>
  350c80:	1c28      	adds	r0, r5, #0
  350c82:	f730 fbcf 	bl	281424 <_ZdlPv>
  350c86:	69a5      	ldr	r5, [r4, #24]
  350c88:	2d00      	cmp	r5, #0
  350c8a:	d005      	beq.n	350c98 <_ZN13CameraManagerD1Ev+0x4c>
  350c8c:	1c28      	adds	r0, r5, #0
  350c8e:	f002 fbfd 	bl	35348c <_ZN9FPSCameraD1Ev>
  350c92:	1c28      	adds	r0, r5, #0
  350c94:	f730 fbc6 	bl	281424 <_ZdlPv>
  350c98:	69e5      	ldr	r5, [r4, #28]
  350c9a:	2d00      	cmp	r5, #0
  350c9c:	d005      	beq.n	350caa <_ZN13CameraManagerD1Ev+0x5e>
  350c9e:	1c28      	adds	r0, r5, #0
  350ca0:	f000 fe54 	bl	35194c <_ZN11DebugCameraD1Ev>
  350ca4:	1c28      	adds	r0, r5, #0
  350ca6:	f730 fbbd 	bl	281424 <_ZdlPv>
  350caa:	1c20      	adds	r0, r4, #0
  350cac:	bd70      	pop	{r4, r5, r6, pc}
