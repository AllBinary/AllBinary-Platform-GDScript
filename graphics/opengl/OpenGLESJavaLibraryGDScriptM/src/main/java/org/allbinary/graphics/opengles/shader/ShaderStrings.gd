# Generated Code Do Not Modify
# package org.allbinary.graphics.opengles.shader
class_name ShaderStrings
extends JObject

const jinterfaces_ShaderStrings = " "
const jclassname_ShaderStrings = "org.allbinary.graphics.opengles.shader.ShaderStrings"
var NO_PROGRAM_HANDLE = "No program handle"
var UNIFORM_BLOCK_HANDLE = "Uniform Block Handle: "
var UNIFORM_HANDLE = "Uniform Handle: "
var UNIFORM_ATTRIBUTE_HANDLE = "Uniform Attribute Handle: "
static var instance = null
static func jget_instance():
    jclinit_ShaderStrings()
    return instance
static func jset_instance(value):
    jclinit_ShaderStrings()
    instance = value
    return value

static var jclinitstate_ShaderStrings = false
static func jclinit_ShaderStrings():
    if jclinitstate_ShaderStrings:
        return
    jclinitstate_ShaderStrings = true
    instance = ShaderStrings.new().jinit_ShaderStrings_0()

func jfields_ShaderStrings():
    return self

func jinit_ShaderStrings_0():
    jclinit_ShaderStrings()
    super.jinit_JObject_0()
    self.jfields_ShaderStrings()
    return self

static func getInstance_0():
    jclinit_ShaderStrings()
    return ShaderStrings.instance

