# Generated Code Do Not Modify
# package org.allbinary.logic.control.workflow
class_name WorkFlowData
extends JObject

const jinterfaces_WorkFlowData = " "
const jclassname_WorkFlowData = "org.allbinary.logic.control.workflow.WorkFlowData"
var WORKFLOWS = "WORKFLOWS"
var WORKFLOW = "WORKFLOW"
var NAME = "WORKFLOW_NAME"
var DATA = "WORKFLOW_DATA"
static var instance = null
static func jget_instance():
    jclinit_WorkFlowData()
    return instance
static func jset_instance(value):
    jclinit_WorkFlowData()
    instance = value
    return value

static var jclinitstate_WorkFlowData = false
static func jclinit_WorkFlowData():
    if jclinitstate_WorkFlowData:
        return
    jclinitstate_WorkFlowData = true
    instance = WorkFlowData.new().jinit_WorkFlowData_0()

func jfields_WorkFlowData():
    return self

static func getInstance_0():
    jclinit_WorkFlowData()
    return WorkFlowData.instance

func jinit_WorkFlowData_0():
    jclinit_WorkFlowData()
    super.jinit_JObject_0()
    self.jfields_WorkFlowData()
    pass
    return self

