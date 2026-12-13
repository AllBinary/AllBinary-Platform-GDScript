# Generated Code Do Not Modify
# package org.allbinary.business.init
class_name InitInfo2
extends JObject

const jinterfaces_InitInfo2 = " "
const jclassname_InitInfo2 = "org.allbinary.business.init.InitInfo2"
var directory = null
static var instance = null
static func jget_instance():
    jclinit_InitInfo2()
    return instance
static func jset_instance(value):
    jclinit_InitInfo2()
    instance = value
    return value

static var jclinitstate_InitInfo2 = false
static func jclinit_InitInfo2():
    if jclinitstate_InitInfo2:
        return
    jclinitstate_InitInfo2 = true
    instance = InitInfo2.new().jinit_InitInfo2_0()

func jfields_InitInfo2():
    self.directory = Directory.getInstance_0()
    return self

func jinit_InitInfo2_0():
    jclinit_InitInfo2()
    super.jinit_JObject_0()
    self.jfields_InitInfo2()
    return self

static func getInstance_0():
    jclinit_InitInfo2()
    return InitInfo2.instance

func isTestHtmlPathValid_1(value):
    return self.directory.create_1(value)

func isMainPathValid_1(value):
    return self.directory.create_1(value)

