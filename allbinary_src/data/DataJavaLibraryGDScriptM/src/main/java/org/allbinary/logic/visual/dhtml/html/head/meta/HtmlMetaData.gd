# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
class_name HtmlMetaData
extends JObject

const jinterfaces_HtmlMetaData = " "
const jclassname_HtmlMetaData = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaData"
var NAME = "HTMLMETA_NAME"
var LABEL = "HTMLMETA_LABEL"
var VALUE = "meta"
static var instance = null
static func jget_instance():
    jclinit_HtmlMetaData()
    return instance
static func jset_instance(value):
    jclinit_HtmlMetaData()
    instance = value
    return value

static var jclinitstate_HtmlMetaData = false
static func jclinit_HtmlMetaData():
    if jclinitstate_HtmlMetaData:
        return
    jclinitstate_HtmlMetaData = true
    instance = HtmlMetaData.new().jinit_HtmlMetaData_0()

func jfields_HtmlMetaData():
    return self

func jinit_HtmlMetaData_0():
    jclinit_HtmlMetaData()
    super.jinit_JObject_0()
    self.jfields_HtmlMetaData()
    pass
    return self

static func getInstance_0():
    jclinit_HtmlMetaData()
    return HtmlMetaData.instance

