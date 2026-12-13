# Generated Code Do Not Modify
# package org.allbinary.logic.visual.dhtml.html.table
class_name HtmlTableData
extends JObject

const jinterfaces_HtmlTableData = " "
const jclassname_HtmlTableData = "org.allbinary.logic.visual.dhtml.html.table.HtmlTableData"
var LEFT = null
var RIGHT = null
var NONE = "none"
var TOP = "top"
var BOTTOM = "bottom"
var TOPBOT = "topbot"
var SIDES = "sides"
var ALL = "all"
var BORDERED = "border"
var BASIC = "basic"
var ROWS = "rows"
var FRAMES = null
static var instance = null
static func jget_instance():
    jclinit_HtmlTableData()
    return instance
static func jset_instance(value):
    jclinit_HtmlTableData()
    instance = value
    return value

static var jclinitstate_HtmlTableData = false
static func jclinit_HtmlTableData():
    if jclinitstate_HtmlTableData:
        return
    jclinitstate_HtmlTableData = true
    instance = HtmlTableData.new().jinit_HtmlTableData_0()

func jfields_HtmlTableData():
    self.LEFT = CommonStrings.getInstance_0().LEFT
    self.RIGHT = CommonStrings.getInstance_0().RIGHT
    self.FRAMES = [self.NONE, self.TOP, self.BOTTOM, self.TOPBOT, self.SIDES, self.ALL, self.BORDERED]
    return self

func jinit_HtmlTableData_0():
    jclinit_HtmlTableData()
    super.jinit_JObject_0()
    self.jfields_HtmlTableData()
    return self

static func getInstance_0():
    jclinit_HtmlTableData()
    return HtmlTableData.instance

