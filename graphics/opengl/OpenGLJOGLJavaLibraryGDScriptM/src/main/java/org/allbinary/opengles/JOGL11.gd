# Generated Code Do Not Modify
# package org.allbinary.opengles
class_name JOGL11
extends JOGL10

const jinterfaces_JOGL11 = " GL11 "
const jclassname_JOGL11 = "org.allbinary.opengles.JOGL11"
var gl11 = null

func jfields_JOGL11():
    return self

func jinit_JOGL11_1(gl):
    self.jinit_JOGL11_2(gl, gl)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_JOGL11_2(gl, gl2):
    super.jinit_JOGL10_2(gl, gl2)
    self.jfields_JOGL11()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.gl11 = getJOGLGL_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func glBindBuffer_2(target, buffer):
    self.gl11.glBindBuffer_2(target, buffer)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glBufferData_4(target, size, data, usage):
    self.gl11.glBufferData_4(target, size, data, usage)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glBufferSubData_4(target, offset, size, data):
    self.gl11.glBufferSubData_4(target, offset, size, data)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClipPlanef_3(plane, equation, offset):
    self.gl11.glClipPlanef_3(plane, equation, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glClipPlanef_2(plane, equation):
    self.gl11.glClipPlanef_2(plane, equation)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glColor4ub_4(red, green, blue, alpha):
    self.gl11.glColor4ub_4(red, green, blue, alpha)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glColorPointer_4(size, type, stride, offset):
    self.gl11.glColorPointer_4(size, type, stride, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDeleteBuffers_3(n, buffers, offset):
    self.gl11.glDeleteBuffers_3(n, buffers, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDeleteBuffers_2(n, buffers):
    self.gl11.glDeleteBuffers_2(n, buffers)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glDrawElements_4(mode, count, type, offset):
    self.gl11.glDrawElements_4(mode, count, type, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGenBuffers_3(n, buffers, offset):
    self.gl11.glGenBuffers_3(n, buffers, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGenBuffers_2(n, buffers):
    self.gl11.glGenBuffers_2(n, buffers)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetBufferParameteriv_4(target, pname, params, offset):
    self.gl11.glGetBufferParameteriv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetBufferParameteriv_3(target, pname, params):
    self.gl11.glGetBufferParameteriv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetClipPlanef_3(pname, eqn, offset):
    self.gl11.glGetClipPlanef_3(pname, eqn, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetClipPlanef_2(pname, eqn):
    self.gl11.glGetClipPlanef_2(pname, eqn)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetFloatv_3(pname, params, offset):
    self.gl11.glGetFloatv_3(pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetFloatv_2(pname, params):
    self.gl11.glGetFloatv_2(pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetLightfv_4(light, pname, params, offset):
    self.gl11.glGetLightfv_4(light, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetLightfv_3(light, pname, params):
    self.gl11.glGetLightfv_3(light, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetMaterialfv_4(face, pname, params, offset):
    self.gl11.glGetMaterialfv_4(face, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetMaterialfv_3(face, pname, params):
    self.gl11.glGetMaterialfv_3(face, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexEnviv_4(env, pname, params, offset):
    self.gl11.glGetTexEnviv_4(env, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexEnviv_3(env, pname, params):
    self.gl11.glGetTexEnviv_3(env, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexParameterfv_4(target, pname, params, offset):
    self.gl11.glGetTexParameterfv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexParameterfv_3(target, pname, params):
    self.gl11.glGetTexParameterfv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexParameteriv_4(target, pname, params, offset):
    self.gl11.glGetTexParameteriv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glGetTexParameteriv_3(target, pname, params):
    self.gl11.glGetTexParameteriv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glIsBuffer_1(buffer):
    return self.gl11.glIsBuffer_1(buffer)

func glIsEnabled_1(cap):
    return self.gl11.glIsEnabled_1(cap)

func glIsTexture_1(texture):
    return self.gl11.glIsTexture_1(texture)

func glNormalPointer_3(type, stride, offset):
    self.gl11.glNormalPointer_3(type, stride, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPointParameterf_2(pname, param):
    self.gl11.glPointParameterf_2(pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPointParameterfv_3(pname, params, offset):
    self.gl11.glPointParameterfv_3(pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glPointParameterfv_2(pname, params):
    self.gl11.glPointParameterfv_2(pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexCoordPointer_4(size, type, stride, offset):
    self.gl11.glTexCoordPointer_4(size, type, stride, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnvi_3(target, pname, param):
    self.gl11.glTexEnvi_3(target, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnviv_4(target, pname, params, offset):
    self.gl11.glTexEnviv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexEnviv_3(target, pname, params):
    self.gl11.glTexEnviv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameterfv_4(target, pname, params, offset):
    self.gl11.glTexParameterfv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameterfv_3(target, pname, params):
    self.gl11.glTexParameterfv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameteri_3(target, pname, param):
    self.gl11.glTexParameteri_3(target, pname, param)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameteriv_4(target, pname, params, offset):
    self.gl11.glTexParameteriv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameteriv_3(target, pname, params):
    self.gl11.glTexParameteriv_3(target, pname, params)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glTexParameterxv_4(target, pname, params, offset):
    self.gl11.glTexParameteriv_4(target, pname, params, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

func glVertexPointer_4(size, type, stride, offset):
    self.gl11.glVertexPointer_4(size, type, stride, offset)
    if JThrowable.any_pending and JThrowable.pending != null: return

