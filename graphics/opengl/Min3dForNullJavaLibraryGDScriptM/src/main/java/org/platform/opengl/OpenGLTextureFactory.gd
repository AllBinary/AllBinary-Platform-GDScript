# Generated Code Do Not Modify
# package org.platform.opengl
class_name OpenGLTextureFactory
extends PlatformTextureBaseFactory

const jinterfaces_OpenGLTextureFactory = " "
const jclassname_OpenGLTextureFactory = "org.platform.opengl.OpenGLTextureFactory"
var gluUtils = null
static var instance = null
static func jget_instance():
    jclinit_OpenGLTextureFactory()
    return instance
static func jset_instance(value):
    jclinit_OpenGLTextureFactory()
    instance = value
    return value

static var jclinitstate_OpenGLTextureFactory = false
static func jclinit_OpenGLTextureFactory():
    if jclinitstate_OpenGLTextureFactory:
        return
    jclinitstate_OpenGLTextureFactory = true
    instance = OpenGLTextureFactory.new().jinit_OpenGLTextureFactory_0()

func jfields_OpenGLTextureFactory():
    self.gluUtils = OpenGLGLUUtils.getInstance_0()
    return self

static func getInstance_0():
    jclinit_OpenGLTextureFactory()
    return OpenGLTextureFactory.instance

func jinit_OpenGLTextureFactory_0():
    jclinit_OpenGLTextureFactory()
    super.jinit_PlatformTextureBaseFactory_0()
    self.jfields_OpenGLTextureFactory()
    pass
    return self

func load_6(gl, target, level, image, border, flip):
    JThrowable.jraise(RuntimeException.new().jinit_RuntimeException_0())
    return

