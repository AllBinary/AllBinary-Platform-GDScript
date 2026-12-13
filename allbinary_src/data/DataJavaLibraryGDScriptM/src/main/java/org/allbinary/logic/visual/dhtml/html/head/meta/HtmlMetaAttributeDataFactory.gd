# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.head.meta
class_name HtmlMetaAttributeDataFactory
extends JObject

const jinterfaces_HtmlMetaAttributeDataFactory = " "
const jclassname_HtmlMetaAttributeDataFactory = "org.allbinary.logic.visual.dhtml.html.head.meta.HtmlMetaAttributeDataFactory"
var NAME = null
var HTTP_EQUIV = null
var CONTENT = null
static var instance = null
static func jget_instance():
    jclinit_HtmlMetaAttributeDataFactory()
    return instance
static func jset_instance(value):
    jclinit_HtmlMetaAttributeDataFactory()
    instance = value
    return value

static var jclinitstate_HtmlMetaAttributeDataFactory = false
static func jclinit_HtmlMetaAttributeDataFactory():
    if jclinitstate_HtmlMetaAttributeDataFactory:
        return
    jclinitstate_HtmlMetaAttributeDataFactory = true
    instance = HtmlMetaAttributeDataFactory.new().jinit_HtmlMetaAttributeDataFactory_0()

func jfields_HtmlMetaAttributeDataFactory():
    self.NAME = HtmlMetaAttributeData.new().jinit_HtmlMetaAttributeData_2(0, "HTMLMETA_ATTRIBUTE_NAME")
    self.HTTP_EQUIV = HtmlMetaAttributeData.new().jinit_HtmlMetaAttributeData_2(1, "HTMLMETA_ATTRIBUTE_HTTPEQUIV")
    self.CONTENT = HtmlMetaAttributeData.new().jinit_HtmlMetaAttributeData_2(2, "HTMLMETA_ATTRIBUTE_CONTENT")
    return self

static func getInstance_0():
    jclinit_HtmlMetaAttributeDataFactory()
    return HtmlMetaAttributeDataFactory.instance

func jinit_HtmlMetaAttributeDataFactory_0():
    jclinit_HtmlMetaAttributeDataFactory()
    super.jinit_JObject_0()
    self.jfields_HtmlMetaAttributeDataFactory()
    pass
    return self

