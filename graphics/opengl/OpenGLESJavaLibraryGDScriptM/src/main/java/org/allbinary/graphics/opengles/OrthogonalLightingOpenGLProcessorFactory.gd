# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles
class_name OrthogonalLightingOpenGLProcessorFactory
extends JObject

const jinterfaces_OrthogonalLightingOpenGLProcessorFactory = " "
const jclassname_OrthogonalLightingOpenGLProcessorFactory = "org.allbinary.graphics.opengles.OrthogonalLightingOpenGLProcessorFactory"
var sceneLightingOrthogonalModeOpenGLProcessor = null
var sceneLightsOrthogonalModeOpenGLProcessor = null
static var instance = null
static func jget_instance():
    jclinit_OrthogonalLightingOpenGLProcessorFactory()
    return instance
static func jset_instance(value):
    jclinit_OrthogonalLightingOpenGLProcessorFactory()
    instance = value
    return value

static var jclinitstate_OrthogonalLightingOpenGLProcessorFactory = false
static func jclinit_OrthogonalLightingOpenGLProcessorFactory():
    if jclinitstate_OrthogonalLightingOpenGLProcessorFactory:
        return
    jclinitstate_OrthogonalLightingOpenGLProcessorFactory = true
    instance = OrthogonalLightingOpenGLProcessorFactory.new().jinit_OrthogonalLightingOpenGLProcessorFactory_0()

func jfields_OrthogonalLightingOpenGLProcessorFactory():
    self.sceneLightingOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance_0()
    self.sceneLightsOrthogonalModeOpenGLProcessor = NullOpenGLProcessorFactory.getInstance_0()
    return self

func jinit_OrthogonalLightingOpenGLProcessorFactory_0():
    jclinit_OrthogonalLightingOpenGLProcessorFactory()
    super.jinit_JObject_0()
    self.jfields_OrthogonalLightingOpenGLProcessorFactory()
    return self

static func getInstance_0():
    jclinit_OrthogonalLightingOpenGLProcessorFactory()
    return OrthogonalLightingOpenGLProcessorFactory.instance

