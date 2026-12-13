# Generated Code Do Not Modify
# package org.allbinary.animation
class_name ShapeTypeFactory
extends JObject

const jinterfaces_ShapeTypeFactory = " "
const jclassname_ShapeTypeFactory = "org.allbinary.animation.ShapeTypeFactory"
var KEY_LINE = "line"
var KEY_CIRCLE = "circle"
var KEY_RECTANGLE = "rectangle"
var KEY_RECT = "rect"
var LINE = null
var CIRCLE = null
var RECTANGLE = null
static var instance = null
static func jget_instance():
    jclinit_ShapeTypeFactory()
    return instance
static func jset_instance(value):
    jclinit_ShapeTypeFactory()
    instance = value
    return value

static var jclinitstate_ShapeTypeFactory = false
static func jclinit_ShapeTypeFactory():
    if jclinitstate_ShapeTypeFactory:
        return
    jclinitstate_ShapeTypeFactory = true
    instance = ShapeTypeFactory.new().jinit_ShapeTypeFactory_0()

func jfields_ShapeTypeFactory():
    return self

static func getInstance_0():
    jclinit_ShapeTypeFactory()
    return ShapeTypeFactory.instance

func jinit_ShapeTypeFactory_0():
    jclinit_ShapeTypeFactory()
    super.jinit_JObject_0()
    self.jfields_ShapeTypeFactory()
    self.LINE = ShapeType.new().jinit_ShapeType_1(self.KEY_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CIRCLE = ShapeType.new().jinit_ShapeType_1(self.KEY_CIRCLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.RECTANGLE = ShapeType.new().jinit_ShapeType_1(self.KEY_RECTANGLE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

