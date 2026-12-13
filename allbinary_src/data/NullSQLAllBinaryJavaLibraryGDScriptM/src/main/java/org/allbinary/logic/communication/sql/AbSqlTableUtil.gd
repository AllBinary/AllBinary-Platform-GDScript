# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlTableUtil
extends JObject

const jinterfaces_AbSqlTableUtil = " "
const jclassname_AbSqlTableUtil = "org.allbinary.logic.communication.sql.AbSqlTableUtil"
var TABLE_LABEL = "Table: "
var stringUtil = null
var commonStrings = null
var commonSeps = null
var sqlStrings = null
static var instance = null
static func jget_instance():
    jclinit_AbSqlTableUtil()
    return instance
static func jset_instance(value):
    jclinit_AbSqlTableUtil()
    instance = value
    return value

static var jclinitstate_AbSqlTableUtil = false
static func jclinit_AbSqlTableUtil():
    if jclinitstate_AbSqlTableUtil:
        return
    jclinitstate_AbSqlTableUtil = true
    instance = AbSqlTableUtil.new().jinit_AbSqlTableUtil_0()

func jfields_AbSqlTableUtil():
    self.stringUtil = StringUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.commonSeps = CommonSeps.getInstance_0()
    self.sqlStrings = SqlStrings.getInstance_0()
    return self

func jinit_AbSqlTableUtil_0():
    jclinit_AbSqlTableUtil()
    super.jinit_JObject_0()
    self.jfields_AbSqlTableUtil()
    return self

static func getInstance_0():
    jclinit_AbSqlTableUtil()
    return AbSqlTableUtil.instance

func backupTable_1(abSqlTable):
    var tableName = abSqlTable.getTableName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return (J.jstrs((J.jstrs(self.TABLE_LABEL) + J.jstrs(tableName))) + J.jstrs(" Backup Failed"))

func restoreTable_2(abSqlTable, portion):
    var tableName = abSqlTable.getTableName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(self.TABLE_LABEL)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(tableName)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringBuffer.append_1(" Restoration Failed")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

