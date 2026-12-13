# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea
class_name WorkAreaDom
extends JObject

const jinterfaces_WorkAreaDom = " "
const jclassname_WorkAreaDom = "org.allbinary.graphics.j2me.workarea.WorkAreaDom"
var name = null
var canvasNodeList = null
static var WORKAREA = "workArea"
static func jget_WORKAREA():
    return WORKAREA
static func jset_WORKAREA(value):
    WORKAREA = value
    return value
static var NAME = "name"
static func jget_NAME():
    return NAME
static func jset_NAME(value):
    NAME = value
    return value
static var FRAMES = "frames"
static func jget_FRAMES():
    return FRAMES
static func jset_FRAMES(value):
    FRAMES = value
    return value

func jfields_WorkAreaDom():
    return self

func jinit_WorkAreaDom_1(document):
    super.jinit_JObject_0()
    self.jfields_WorkAreaDom()
    var workAreaNodeList = document.getElementsByTagName_1(WorkAreaDom.WORKAREA)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (workAreaNodeList != null):
        var numberOfworkAreas = workAreaNodeList.getLength_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if (numberOfworkAreas == 1):
            var numberOfNodes = workAreaNodeList.getLength_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var nameNode = DomHelper.getInstance_0().searchNodeList_2(WorkAreaDom.NAME, workAreaNodeList.item_1(0).getChildNodes_0())
            if JThrowable.any_pending and JThrowable.pending != null: return self
            var nameTextNode = nameNode.getFirstChild_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
            self.name = nameTextNode.getNodeValue_0()
            if JThrowable.any_pending and JThrowable.pending != null: return self
        else:
            JThrowable.jraise(Exception.new().jinit_Exception_1((J.jstrs("Wrong Number of WorkAreas: ") + J.jstr(numberOfworkAreas))))
            return self
        if JThrowable.any_pending and JThrowable.pending != null: return self
        self.canvasNodeList = DomHelper.getInstance_0().getChildrenWithoutTextNodes_2(WorkAreaDom.FRAMES, workAreaNodeList.item_1(0).getChildNodes_0())
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("workArea Node Not Found"))
        return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func getCanvasNodes_0():
    return self.canvasNodeList

