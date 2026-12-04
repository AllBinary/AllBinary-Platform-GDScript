# Generated Code Do Not Modify
# package org.allbinary.image.opengles
class_name OpenGLESImageDraw
extends JObject

const jinterfaces_OpenGLESImageDraw = " "
const jclassname_OpenGLESImageDraw = "org.allbinary.image.opengles.OpenGLESImageDraw"
static var instance = null
static func jget_instance():
    jclinit_OpenGLESImageDraw()
    return instance
static func jset_instance(value):
    jclinit_OpenGLESImageDraw()
    instance = value
    return value

static var jclinitstate_OpenGLESImageDraw = false
static func jclinit_OpenGLESImageDraw():
    if jclinitstate_OpenGLESImageDraw:
        return
    jclinitstate_OpenGLESImageDraw = true
    instance = OpenGLESImageDraw.new().jinit_OpenGLESImageDraw_0()

func jfields_OpenGLESImageDraw():
    return self

func jinit_OpenGLESImageDraw_0():
    jclinit_OpenGLESImageDraw()
    super.jinit_JObject_0()
    self.jfields_OpenGLESImageDraw()
    return self

static func getInstance_0():
    jclinit_OpenGLESImageDraw()
    return OpenGLESImageDraw.instance

func drawRegion_9(gl, viewHeight, x_src, y_src, width, height, x, y, z):
    pass

func draw_4(gl, x, y, z):
    pass

