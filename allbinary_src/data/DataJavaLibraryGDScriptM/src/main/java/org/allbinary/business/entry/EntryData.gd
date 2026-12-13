# Generated Code Do Not Modify
# package org.allbinary.business.entry
class_name EntryData
extends JObject

const jinterfaces_EntryData = " "
const jclassname_EntryData = "org.allbinary.business.entry.EntryData"
var ID = "ENTRY_ID"
var ENCRYPTION = "ENTRY_ENCRYPTION"
var TIMECREATED = "ENTRY_TIMECREATED"
var LASTMODIFIED = "ENTRY_LASTMODIFIED"
var DEFAULT = "ENTRY_DEFAULT"
var SPECIAL = "ENTRY_SPECIAL"
var ENABLE = "ENTRY_ENABLE"
var YES = "Yes"
var NO = "No"
static var instance = null
static func jget_instance():
    jclinit_EntryData()
    return instance
static func jset_instance(value):
    jclinit_EntryData()
    instance = value
    return value

static var jclinitstate_EntryData = false
static func jclinit_EntryData():
    if jclinitstate_EntryData:
        return
    jclinitstate_EntryData = true
    instance = EntryData.new().jinit_EntryData_0()

func jfields_EntryData():
    return self

static func getInstance_0():
    jclinit_EntryData()
    return EntryData.instance

func jinit_EntryData_0():
    jclinit_EntryData()
    super.jinit_JObject_0()
    self.jfields_EntryData()
    pass
    return self

