# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.input
class_name HtmlInputData
extends JObject

const jinterfaces_HtmlInputData = " "
const jclassname_HtmlInputData = "org.allbinary.logic.visual.dhtml.html.input.HtmlInputData"
var TEXT = "text"
var RADIO = "radio"
var CHECKBOX = "checkbox"
var HIDDEN = "hidden"
var IMAGE = "image"
var PASSWORD = "password"
var RESET = "reset"
var SUBMIT = "submit"
var TYPES = null
static var instance = null
static func jget_instance():
    jclinit_HtmlInputData()
    return instance
static func jset_instance(value):
    jclinit_HtmlInputData()
    instance = value
    return value

static var jclinitstate_HtmlInputData = false
static func jclinit_HtmlInputData():
    if jclinitstate_HtmlInputData:
        return
    jclinitstate_HtmlInputData = true
    instance = HtmlInputData.new().jinit_HtmlInputData_0()

func jfields_HtmlInputData():
    self.TYPES = [self.TEXT, self.RADIO, self.CHECKBOX, self.HIDDEN, self.IMAGE, self.PASSWORD, self.RADIO, self.RESET, self.SUBMIT]
    return self

func jinit_HtmlInputData_0():
    jclinit_HtmlInputData()
    super.jinit_JObject_0()
    self.jfields_HtmlInputData()
    return self

static func getInstance_0():
    jclinit_HtmlInputData()
    return HtmlInputData.instance

