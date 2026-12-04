# Generated Code Do Not Modify
# package org.platform.opengl
class_name OpenGLGLU
extends JObject

const jinterfaces_OpenGLGLU = " "
const jclassname_OpenGLGLU = "org.platform.opengl.OpenGLGLU"
static var instance = null
static func jget_instance():
    jclinit_OpenGLGLU()
    return instance
static func jset_instance(value):
    jclinit_OpenGLGLU()
    instance = value
    return value

static var jclinitstate_OpenGLGLU = false
static func jclinit_OpenGLGLU():
    if jclinitstate_OpenGLGLU:
        return
    jclinitstate_OpenGLGLU = true
    instance = OpenGLGLU.new().jinit_OpenGLGLU_0()

func jfields_OpenGLGLU():
    return self

func jinit_OpenGLGLU_0():
    jclinit_OpenGLGLU()
    super.jinit_JObject_0()
    self.jfields_OpenGLGLU()
    return self

static func getInstance_0():
    jclinit_OpenGLGLU()
    return OpenGLGLU.instance

func gluLookAt_10(gl, eyeX, eyeY, eyeZ, centerX, centerY, centerZ, upX, upY, upZ):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

func gluProject_12(gl, objX, objY, objZ, model, modelOffset, project, projectOffset, view, viewOffset, win, winOffset):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func gluUnProject_12(gl, winX, winY, winZ, model, modelOffset, project, projectOffset, view, viewOffset, obj, objOffset):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return 0

func glFrustumf_7(gl, lt, rt, btm, top, zNear, zFar):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

