# Generated Code Do Not Modify
# package org.allbinary.opengles
class_name JOGL10
extends JObject

const jinterfaces_JOGL10 = " GL10 "
const jclassname_JOGL10 = "org.allbinary.opengles.JOGL10"
var RED = "red: "
var GREEN = " green: "
var BLUE = " blue: "
var ALPHA = " alpha: "
var PNAME = "pname: "
var _PNAME = " pname: "
var PARAM = " param: "
var PARAMS = " params: "
var LIGHT = "light: "
var FACE = "face: "
var TARGET = "target: "
var gl10 = null
var glu = null
var GL_LINE = 0
var GL_QUAD_STRIP = 0

func jfields_JOGL10():
    return self

func jinit_JOGL10_2(gl, gl2):
    super.jinit_JObject_0()
    self.jfields_JOGL10()
    self.gl10 = gl2
    self.glu = GLU.createGLU_1(self.gl10)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.GL_LINE = GL2.GL_LINE
    self.GL_QUAD_STRIP = GL2.GL_QUAD_STRIP
    return self

func getJOGLGL_0():
    return self.gl10

func glActiveTexture_1(texture):
    self.gl10.glActiveTexture_1(texture)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glAlphaFunc_2(func_, ref):
    self.gl10.glAlphaFunc_2(func_, ref)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glBindTexture_2(target, texture):
    self.gl10.glBindTexture_2(target, texture)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glBlendFunc_2(sfactor, dfactor):
    self.gl10.glBlendFunc_2(sfactor, dfactor)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClear_1(mask):
    self.gl10.glClear_1(mask)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClearColor_4(red, green, blue, alpha):
    self.gl10.glClearColor_4(red, green, blue, alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClearDepthf_1(depth):
    self.gl10.glClearDepthf_1(depth)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClearStencil_1(s):
    self.gl10.glClearStencil_1(s)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClientActiveTexture_1(texture):
    self.gl10.glClientActiveTexture_1(texture)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glColor4f_4(red, green, blue, alpha):
    self.gl10.glColor4f_4(red, green, blue, alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glColorMask_4(red, green, blue, alpha):
    self.gl10.glColorMask_4(red, green, blue, alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glColorPointer_4(size, type, stride, pointer):
    self.gl10.glColorPointer_4(size, type, stride, pointer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glCompressedTexImage2D_8(target, level, internalformat, width, height, border, imageSize, data):
    self.gl10.glCompressedTexImage2D_8(target, level, internalformat, width, height, border, imageSize, data)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glCompressedTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, imageSize, data):
    self.gl10.glCompressedTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, imageSize, data)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glCopyTexImage2D_8(target, level, internalformat, x, y, width, height, border):
    self.gl10.glCopyTexImage2D_8(target, level, internalformat, x, y, width, height, border)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glCopyTexSubImage2D_8(target, level, xoffset, yoffset, x, y, width, height):
    self.gl10.glCopyTexSubImage2D_8(target, level, xoffset, yoffset, x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glCullFace_1(mode):
    self.gl10.glCullFace_1(mode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDeleteTextures_3(n, textures, offset):
    self.gl10.glDeleteTextures_3(n, textures, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDeleteTextures_2(n, textures):
    self.gl10.glDeleteTextures_2(n, textures)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDepthFunc_1(func_):
    self.gl10.glDepthFunc_1(func_)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDepthMask_1(flag):
    self.gl10.glDepthMask_1(flag)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDepthRangef_2(zNear, zFar):
    self.gl10.glDepthRangef_2(zNear, zFar)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDisable_1(cap):
    self.gl10.glDisable_1(cap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDisableClientState_1(array):
    self.gl10.glDisableClientState_1(array)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDrawArrays_3(mode, first, count):
    self.gl10.glDrawArrays_3(mode, first, count)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDrawElements_4(mode, count, type, indices):
    self.gl10.glDrawElements_4(mode, count, type, indices)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glEnable_1(cap):
    self.gl10.glEnable_1(cap)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glEnableClientState_1(array):
    self.gl10.glEnableClientState_1(array)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFinish_0():
    self.gl10.glFinish_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFlush_0():
    self.gl10.glFlush_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFogf_2(pname, param):
    self.gl10.glFogf_2(pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFogfv_3(pname, params, offset):
    self.gl10.glFogfv_3(pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFogfv_2(pname, params):
    self.gl10.glFogfv_2(pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFrontFace_1(mode):
    self.gl10.glFrontFace_1(mode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glFrustumf_6(left, right, bottom, top, zNear, zFar):
    self.gl10.glFrustumf_6(left, right, bottom, top, zNear, zFar)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGenTextures_3(n, textures, offset):
    self.gl10.glGenTextures_3(n, textures, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGenTextures_2(n, textures):
    self.gl10.glGenTextures_2(n, textures)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetError_0():
    return self.gl10.glGetError_0()

func glGetIntegerv_3(pname, params, offset):
    self.gl10.glGetIntegerv_3(pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetIntegerv_2(pname, params):
    self.gl10.glGetIntegerv_2(pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetString_1(name):
    return self.gl10.glGetString_1(name)

func glHint_2(target, mode):
    self.gl10.glHint_2(target, mode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightModelf_2(pname, param):
    self.gl10.glLightModelf_2(pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightModelfv_3(pname, params, offset):
    self.gl10.glLightModelfv_3(pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightModelfv_2(pname, params):
    self.gl10.glLightModelfv_2(pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightf_3(light, pname, param):
    self.gl10.glLightf_3(light, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightfv_4(light, pname, params, offset):
    self.gl10.glLightfv_4(light, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLightfv_3(light, pname, params):
    self.gl10.glLightfv_3(light, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLineWidth_1(width):
    self.gl10.glLineWidth_1(width)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLoadIdentity_0():
    self.gl10.glLoadIdentity_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLoadMatrixf_2(m, offset):
    self.gl10.glLoadMatrixf_2(m, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLoadMatrixf_1(m):
    self.gl10.glLoadMatrixf_1(m)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glLogicOp_1(opcode):
    self.gl10.glLogicOp_1(opcode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMaterialf_3(face, pname, param):
    self.gl10.glMaterialf_3(face, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMaterialfv_4(face, pname, params, offset):
    self.gl10.glMaterialfv_4(face, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMaterialfv_3(face, pname, params):
    self.gl10.glMaterialfv_3(face, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMatrixMode_1(mode):
    self.gl10.glMatrixMode_1(mode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMultMatrixf_2(m, offset):
    self.gl10.glMultMatrixf_2(m, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMultMatrixf_1(m):
    self.gl10.glMultMatrixf_1(m)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glMultiTexCoord4f_5(target, s, t, r, q):
    self.gl10.glMultiTexCoord4f_5(target, s, t, r, q)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glNormal3f_3(nx, ny, nz):
    self.gl10.glNormal3f_3(nx, ny, nz)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glNormalPointer_3(type, stride, pointer):
    self.gl10.glNormalPointer_3(type, stride, pointer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glOrthof_6(left, right, bottom, top, zNear, zFar):
    self.gl10.glOrthof_6(left, right, bottom, top, zNear, zFar)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPixelStorei_2(pname, param):
    self.gl10.glPixelStorei_2(pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPointSize_1(size):
    self.gl10.glPointSize_1(size)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPolygonOffset_2(factor, units):
    self.gl10.glPolygonOffset_2(factor, units)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPopMatrix_0():
    self.gl10.glPopMatrix_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPushMatrix_0():
    self.gl10.glPushMatrix_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glReadPixels_7(x, y, width, height, format, type, pixels):
    self.gl10.glReadPixels_7(x, y, width, height, format, type, pixels)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glRotatef_4(angle, x, y, z):
    self.gl10.glRotatef_4(angle, x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glRotatex_4(angle, x, y, z):
    self.gl10.glRotatef_4(angle, x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glSampleCoverage_2(value, invert):
    self.gl10.glSampleCoverage_2(value, invert)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glScalef_3(x, y, z):
    self.gl10.glScalef_3(x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glScalex_3(x, y, z):
    self.gl10.glScalef_3(x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glScissor_4(x, y, width, height):
    self.gl10.glScissor_4(x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glShadeModel_1(mode):
    self.gl10.glShadeModel_1(mode)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glStencilFunc_3(func_, ref, mask):
    self.gl10.glStencilFunc_3(func_, ref, mask)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glStencilMask_1(mask):
    self.gl10.glStencilMask_1(mask)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glStencilOp_3(fail, zfail, zpass):
    self.gl10.glStencilOp_3(fail, zfail, zpass)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexCoordPointer_4(size, type, stride, pointer):
    self.gl10.glTexCoordPointer_4(size, type, stride, pointer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnvf_3(target, pname, param):
    self.gl10.glTexEnvf_3(target, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnvfv_4(target, pname, params, offset):
    self.gl10.glTexEnvfv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnvfv_3(target, pname, params):
    self.gl10.glTexEnvfv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexImage2D_9(target, level, internalformat, width, height, border, format, type, pixels):
    self.gl10.glTexImage2D_9(target, level, internalformat, width, height, border, format, type, pixels)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameterf_3(target, pname, param):
    self.gl10.glTexParameterf_3(target, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameteri_3(target, pname, param):
    self.gl10.glTexParameteri_3(target, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, type, pixels):
    self.gl10.glTexSubImage2D_9(target, level, xoffset, yoffset, width, height, format, type, pixels)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTranslatef_3(x, y, z):
    self.gl10.glTranslatef_3(x, y, z)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glVertexPointer_4(size, type, stride, pointer):
    self.gl10.glVertexPointer_4(size, type, stride, pointer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glViewport_4(x, y, width, height):
    self.gl10.glViewport_4(x, y, width, height)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glBegin_1(i):
    self.gl10.glBegin_1(i)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glEnd_0():
    self.gl10.glEnd_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func glVertex3f_3(f, f2, f3):
    self.gl10.glVertex3f_3(f, f2, f3)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPolygonMode_2(i, i1):
    self.gl10.glPolygonMode_2(i, i1)
    if JThrowable.any_pending and JThrowable.pending != null: return

