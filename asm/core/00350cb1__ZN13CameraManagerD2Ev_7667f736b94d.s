/* _ZN13CameraManagerD2Ev
 * CameraManager::~CameraManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57390
 * Address: 0x00350cb1  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57390
 * Status: analysis listing
 */

00350cb0 <_ZN13CameraManagerD2Ev>:
  350cb0:	b570      	push	{r4, r5, r6, lr}
  350cb2:	68c5      	ldr	r5, [r0, #12]
  350cb4:	1c04      	adds	r4, r0, #0
  350cb6:	2d00      	cmp	r5, #0
  350cb8:	d005      	beq.n	350cc6 <_ZN13CameraManagerD2Ev+0x16>
  350cba:	1c28      	adds	r0, r5, #0
  350cbc:	f002 f960 	bl	352f80 <_ZN12FollowCameraD1Ev>
  350cc0:	1c28      	adds	r0, r5, #0
  350cc2:	f730 fbaf 	bl	281424 <_ZdlPv>
  350cc6:	6925      	ldr	r5, [r4, #16]
  350cc8:	2d00      	cmp	r5, #0
  350cca:	d005      	beq.n	350cd8 <_ZN13CameraManagerD2Ev+0x28>
  350ccc:	1c28      	adds	r0, r5, #0
  350cce:	f003 fd51 	bl	354774 <_ZN13VehicleCameraD1Ev>
  350cd2:	1c28      	adds	r0, r5, #0
  350cd4:	f730 fba6 	bl	281424 <_ZdlPv>
  350cd8:	6965      	ldr	r5, [r4, #20]
  350cda:	2d00      	cmp	r5, #0
  350cdc:	d005      	beq.n	350cea <_ZN13CameraManagerD2Ev+0x3a>
  350cde:	1c28      	adds	r0, r5, #0
  350ce0:	f001 fbc8 	bl	352474 <_ZN12FlyingCameraD1Ev>
  350ce4:	1c28      	adds	r0, r5, #0
  350ce6:	f730 fb9d 	bl	281424 <_ZdlPv>
  350cea:	69a5      	ldr	r5, [r4, #24]
  350cec:	2d00      	cmp	r5, #0
  350cee:	d005      	beq.n	350cfc <_ZN13CameraManagerD2Ev+0x4c>
  350cf0:	1c28      	adds	r0, r5, #0
  350cf2:	f002 fbcb 	bl	35348c <_ZN9FPSCameraD1Ev>
  350cf6:	1c28      	adds	r0, r5, #0
  350cf8:	f730 fb94 	bl	281424 <_ZdlPv>
  350cfc:	69e5      	ldr	r5, [r4, #28]
  350cfe:	2d00      	cmp	r5, #0
  350d00:	d005      	beq.n	350d0e <_ZN13CameraManagerD2Ev+0x5e>
  350d02:	1c28      	adds	r0, r5, #0
  350d04:	f000 fe22 	bl	35194c <_ZN11DebugCameraD1Ev>
  350d08:	1c28      	adds	r0, r5, #0
  350d0a:	f730 fb8b 	bl	281424 <_ZdlPv>
  350d0e:	1c20      	adds	r0, r4, #0
  350d10:	bd70      	pop	{r4, r5, r6, pc}
