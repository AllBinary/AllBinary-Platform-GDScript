# Generated Code Do Not Modify
# package org.allbinary.business.page
class_name PageData
extends JObject

const jinterfaces_PageData = " "
const jclassname_PageData = "org.allbinary.business.page.PageData"
var NAME = "PAGE_NAME"
static var instance = null
static func jget_instance():
    jclinit_PageData()
    return instance
static func jset_instance(value):
    jclinit_PageData()
    instance = value
    return value

static var jclinitstate_PageData = false
static func jclinit_PageData():
    if jclinitstate_PageData:
        return
    jclinitstate_PageData = true
    instance = PageData.new().jinit_PageData_0()

func jfields_PageData():
    return self

static func getInstance_0():
    jclinit_PageData()
    return PageData.instance

func jinit_PageData_0():
    jclinit_PageData()
    super.jinit_JObject_0()
    self.jfields_PageData()
    pass
    return self

