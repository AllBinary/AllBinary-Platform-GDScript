# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
class_name LoadedShaderManager
extends JObject

const jinterfaces_LoadedShaderManager = " "
const jclassname_LoadedShaderManager = "org.allbinary.graphics.opengles.shader.LoadedShaderManager"
static var instance = null
static func jget_instance():
    jclinit_LoadedShaderManager()
    return instance
static func jset_instance(value):
    jclinit_LoadedShaderManager()
    instance = value
    return value

static var jclinitstate_LoadedShaderManager = false
static func jclinit_LoadedShaderManager():
    if jclinitstate_LoadedShaderManager:
        return
    jclinitstate_LoadedShaderManager = true
    instance = ShaderManager.new().jinit_ShaderManager_2((((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))

func jfields_LoadedShaderManager():
    return self

func jinit_LoadedShaderManager_0():
    jclinit_LoadedShaderManager()
    super.jinit_JObject_0()
    self.jfields_LoadedShaderManager()
    return self

static func getInstance_0():
    jclinit_LoadedShaderManager()
    return LoadedShaderManager.instance

