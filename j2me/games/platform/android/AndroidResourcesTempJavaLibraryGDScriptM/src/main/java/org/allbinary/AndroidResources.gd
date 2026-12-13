# Generated Code Do Not Modify
# package org.allbinary
class_name AndroidResources
extends JObject

const jinterfaces_AndroidResources = " "
const jclassname_AndroidResources = "org.allbinary.AndroidResources"
var drawable = null
var id = null
var layout = null
var raw = null
var string = null
static var instance = null
static func jget_instance():
    jclinit_AndroidResources()
    return instance
static func jset_instance(value):
    jclinit_AndroidResources()
    instance = value
    return value

static var jclinitstate_AndroidResources = false
static func jclinit_AndroidResources():
    if jclinitstate_AndroidResources:
        return
    jclinitstate_AndroidResources = true
    instance = AndroidResources.new().jinit_AndroidResources_0()

func jfields_AndroidResources():
    self.drawable = R.drawable.new().jinit_drawable_0()
    self.id = R.id.new().jinit_id_0()
    self.layout = R.layout.new().jinit_layout_0()
    self.raw = R.raw.new().jinit_raw_0()
    self.string = R.string.new().jinit_string_0()
    return self

func jinit_AndroidResources_0():
    jclinit_AndroidResources()
    super.jinit_JObject_0()
    self.jfields_AndroidResources()
    return self

static func getInstance_0():
    jclinit_AndroidResources()
    return AndroidResources.instance

