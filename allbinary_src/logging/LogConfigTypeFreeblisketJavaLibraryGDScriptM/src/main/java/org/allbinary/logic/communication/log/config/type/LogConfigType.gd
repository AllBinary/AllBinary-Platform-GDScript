# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log.config.type
class_name LogConfigType
extends JObject

const jinterfaces_LogConfigType = " "
const jclassname_LogConfigType = "org.allbinary.logic.communication.log.config.type.LogConfigType"
var logUtil = null
var name = null
var description = null
static var availableLogConfigTypes = null
static func jget_availableLogConfigTypes():
    jclinit_LogConfigType()
    return availableLogConfigTypes
static func jset_availableLogConfigTypes(value):
    jclinit_LogConfigType()
    availableLogConfigTypes = value
    return value

static var jclinitstate_LogConfigType = false
static func jclinit_LogConfigType():
    if jclinitstate_LogConfigType:
        return
    jclinitstate_LogConfigType = true
    availableLogConfigTypes = BasicArrayListD.new().jinit_BasicArrayListD_0()

func jfields_LogConfigType():
    self.logUtil = LogUtil.getInstance_0()
    return self

func jinit_LogConfigType_2(name, description):
    jclinit_LogConfigType()
    super.jinit_JObject_0()
    self.jfields_LogConfigType()
    self.name = name
    self.description = description
    LogConfigType.availableLogConfigTypes.add_1(self)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func getDescription_0():
    return self.description

func setName_1(value):
    self.name = value

func setDescription_1(value):
    self.description = value

