# Generated Code Do Not Modify
# package org.allbinary.game.input.form
class_name NullRTSFormInputFactory
extends JObject

const jinterfaces_NullRTSFormInputFactory = " "
const jclassname_NullRTSFormInputFactory = "org.allbinary.game.input.form.NullRTSFormInputFactory"
static var SINGLETON = null
static func jget_SINGLETON():
    jclinit_NullRTSFormInputFactory()
    return SINGLETON
static func jset_SINGLETON(value):
    jclinit_NullRTSFormInputFactory()
    SINGLETON = value
    return value

static var jclinitstate_NullRTSFormInputFactory = false
static func jclinit_NullRTSFormInputFactory():
    if jclinitstate_NullRTSFormInputFactory:
        return
    jclinitstate_NullRTSFormInputFactory = true
    SINGLETON = RTSFormInput.new().jinit_RTSFormInput_1(BasicGroupFactory.getInstance_0().NONE_ARRAY)

func jfields_NullRTSFormInputFactory():
    return self

func jinit_NullRTSFormInputFactory_0():
    jclinit_NullRTSFormInputFactory()
    super.jinit_JObject_0()
    self.jfields_NullRTSFormInputFactory()
    return self

static func getInstance_0():
    jclinit_NullRTSFormInputFactory()
    return NullRTSFormInputFactory.SINGLETON

