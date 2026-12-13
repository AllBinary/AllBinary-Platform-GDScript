# Generated Code Do Not Modify
# package org.allbinary.graphics.j2me
class_name StatusFactory
extends JObject

const jinterfaces_StatusFactory = " "
const jclassname_StatusFactory = "org.allbinary.graphics.j2me.StatusFactory"
var logUtil = null
var SETSTATUS = "setStatus"
var STATUS_LABEL = "Status: "
static var instance = null
static func jget_instance():
    jclinit_StatusFactory()
    return instance
static func jset_instance(value):
    jclinit_StatusFactory()
    instance = value
    return value

static var jclinitstate_StatusFactory = false
static func jclinit_StatusFactory():
    if jclinitstate_StatusFactory:
        return
    jclinitstate_StatusFactory = true
    instance = StatusFactory.new().jinit_StatusFactory_0()

func jfields_StatusFactory():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_StatusFactory_0():
    jclinit_StatusFactory()
    super.jinit_JObject_0()
    self.jfields_StatusFactory()
    return self

static func getInstance_0():
    jclinit_StatusFactory()
    return StatusFactory.instance

func setStatusNoLog_1(status):
    MyFrame.statusJLabel.setText_1(status)
    if JThrowable.any_pending and JThrowable.pending != null: return

func setStatus_1(status):
    setStatusNoLog_1(status)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.logUtil.putF_3((J.jstrs(self.STATUS_LABEL) + J.jstrs(status)), self, self.SETSTATUS)
    if JThrowable.any_pending and JThrowable.pending != null: return

