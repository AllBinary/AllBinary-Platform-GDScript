# Generated Code Do Not Modify
# package org.allbinary.data.tables
class_name TableDataFactory
extends JObject

const jinterfaces_TableDataFactory = " "
const jclassname_TableDataFactory = "org.allbinary.data.tables.TableDataFactory"
var INTEGER_MAX_VALUE_STRING = null
var ZERO_STRING = null
static var instance = null
static func jget_instance():
    jclinit_TableDataFactory()
    return instance
static func jset_instance(value):
    jclinit_TableDataFactory()
    instance = value
    return value

static var jclinitstate_TableDataFactory = false
static func jclinit_TableDataFactory():
    if jclinitstate_TableDataFactory:
        return
    jclinitstate_TableDataFactory = true
    instance = TableDataFactory.new().jinit_TableDataFactory_0()

func jfields_TableDataFactory():
    self.INTEGER_MAX_VALUE_STRING = Integer.toString_1(Integer.MAX_VALUE)
    self.ZERO_STRING = CommonPhoneStrings.getInstance_0().ZERO
    return self

func jinit_TableDataFactory_0():
    jclinit_TableDataFactory()
    super.jinit_JObject_0()
    self.jfields_TableDataFactory()
    return self

static func getInstance_0():
    jclinit_TableDataFactory()
    return TableDataFactory.instance

