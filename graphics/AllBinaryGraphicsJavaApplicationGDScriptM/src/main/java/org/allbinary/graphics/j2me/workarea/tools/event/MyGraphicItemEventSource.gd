# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me.workarea.tools.event
class_name MyGraphicItemEventSource
extends JObject

const jinterfaces_MyGraphicItemEventSource = " "
const jclassname_MyGraphicItemEventSource = "org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource"
var command = null
var treeNode = null
var angle = 0.0

func jfields_MyGraphicItemEventSource():
    return self

func jinit_MyGraphicItemEventSource_2(command, treeNode):
    super.jinit_JObject_0()
    self.jfields_MyGraphicItemEventSource()
    self.command = command
    self.treeNode = treeNode
    return self

func jinit_MyGraphicItemEventSource_3(command, angle, treeNode):
    super.jinit_JObject_0()
    self.jfields_MyGraphicItemEventSource()
    self.command = command
    self.treeNode = treeNode
    setAngle_1(angle)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getCommand_0():
    return self.command

func getTreeNode_0():
    return self.treeNode

func getAngle_0():
    return self.angle

func setAngle_1(angle):
    self.angle = angle

