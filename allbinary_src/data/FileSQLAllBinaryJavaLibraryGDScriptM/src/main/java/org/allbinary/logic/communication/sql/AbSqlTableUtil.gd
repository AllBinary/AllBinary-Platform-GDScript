# Generated Code Do Not Modify
# package org.allbinary.logic.communication.sql
class_name AbSqlTableUtil
extends JObject

const jinterfaces_AbSqlTableUtil = " "
const jclassname_AbSqlTableUtil = "org.allbinary.logic.communication.sql.AbSqlTableUtil"
var logUtil = null
var EXTENSION = ".adb"
var END = "')\n"
var SAVING_BACKUP_PATH = "Saving Backup: Path: "
var FILE_LABEL = " File: "
var METHOD_RESTORE_TABLE = "restoreTable()"
var METHOD_BACKUP_TABLE = "backupTable()"
var METHOD_BACKUP_FILE = "backupFile()"
var METHOD_GET_OUTPUT_STREAM = "getOutputStream()"
var TABLE_CREATION_SUCCESS = "Table Creation Successful: "
var DROPPED_SUCCESS = " Dropped Successfully"
var SAVING = "Saving: "
var APPENDING = "Appending: "
var TABLE_LABEL = "Table: "
var BACKUP_SUCCESS = " Backup Success"
var ERROR_CREATING = "Error Creating: "
var TOTAL_LABEL = " Total: "
var SECTION_LABEL = " Section: "
var DASH = " - "
var PORTION_RESTORED = " Portion Restored"
var specialCharArray = null
var NEW_LINE = "\\n"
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
    self.logUtil = LogUtil.getInstance_0()
    self.specialCharArray = [10, 12, 13]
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

func getOutputStream_2(backupPath, tableName):
    while true:
        var fileName = (J.jstrs(tableName) + J.jstrs(self.EXTENSION))
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3((J.jstrs(self.SAVING) + J.jstrs(tableName)), self, self.METHOD_GET_OUTPUT_STREAM)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupFilePath = AbPath.new().jinit_AbPath_2(backupPath, fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupFile = AbFile.createAbFile_1(backupFilePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if backupFile.exists_0():
            backupFile_3(backupFilePath, backupPath, tableName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            backupFile.delete_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        backupFile.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outputStream = AbFileOutputStream.new().jinit_AbFileOutputStream_1(backupFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return outputStream
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4("Create File", self, self.METHOD_GET_OUTPUT_STREAM, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func backupFile_3(path, backupPath, tableName):
    while true:
        var calendar = Calendar.getInstance_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var timeLong = calendar.getTimeInMillis_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var time = J.d_toString_0(timeLong)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var fileName = (J.jstrs(tableName) + J.jstrs(self.EXTENSION))
        stringBuffer.append_1(backupPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(time)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupAbPath = AbPath.new().jinit_AbPath_1(J.d_toString_0(stringBuffer))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.SAVING_BACKUP_PATH)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(backupAbPath.toFileSystemString_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.FILE_LABEL)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(fileName)
            if JThrowable.any_pending and JThrowable.pending != null: break
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_BACKUP_FILE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        Directory.create_1(backupAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupFileBak = AbFile.createAbFile_1(backupAbPath.toFileSystemString_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        backupFileBak.createNewFile_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileUtil.getInstance_0().copy_2(path, backupAbPath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4(self.commonStrings.EXCEPTION, self, self.METHOD_BACKUP_FILE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return false
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

func convertNewLines_1(value):
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var index = 0
    var lastIndex = 0
    while (index < J.s_length_0(value)):
        index = J.s_indexOf_2(value, self.specialCharArray[0], lastIndex)
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if (index != (((int(-1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)):
            var nextLine = J.s_substring_2(value, lastIndex, (((int(index - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(nextLine)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            stringBuffer.append_1(self.NEW_LINE)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
            lastIndex = (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
        else:
            break
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (lastIndex < J.s_length_0(value)):
        stringBuffer.append_1(J.s_substring_2(value, lastIndex, J.s_length_0(value)))
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringBuffer)

func backupTable_1(abSqlTable):
    var tableName = abSqlTable.getTableName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var count = 0
        var sqlStatement = (J.jstr(self.sqlStrings.SELECT_ALL_FROM) + J.jstrs(tableName))
        var path = (J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstrs(PATH_GLOBALS.getInstance_0().BACKUP_PATH))
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not Directory.create_1(AbPath.new().jinit_AbPath_1(path))):
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs(self.ERROR_CREATING) + J.jstrs(path)), self, self.METHOD_BACKUP_TABLE)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rset = abSqlTable.executeSQLStatement_1(sqlStatement)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var rsmd = rset.getMetaData_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var colNum = rsmd.getColumnCount_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var QUERY_START = J.d_toString_0(StringBuilder.new().jinit_StringBuilder_0().append_1(self.sqlStrings.INSERT_INTO).append_1(tableName).append_1(self.sqlStrings.VALUES))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var outputStream = getOutputStream_2(path, tableName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        while rset.next_0():
            stringBuffer.delete_2(0, stringBuffer.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(QUERY_START)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if true:
                var i = 1
                while (i < colNum):
                    var value = rset.getString_1(i)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(convertNewLines_1(value))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    stringBuffer.append_1(self.sqlStrings.SINGLE_QUOTE_COMMA_SEP)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    i = J.jint(i + 1)
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(rset.getString_1(colNum))
            if JThrowable.any_pending and JThrowable.pending != null: break
            stringBuffer.append_1(self.END)
            if JThrowable.any_pending and JThrowable.pending != null: break
            var sqlStatementLine = J.d_toString_0(stringBuffer)
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                self.logUtil.putF_3((J.jstrs(self.APPENDING) + J.jstrs(sqlStatementLine)), self, self.METHOD_BACKUP_TABLE)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            outputStream.write_1(J.s_getBytes_0(sqlStatementLine))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        StreamUtil.getInstance_0().close_1(outputStream)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return (J.jstrs((J.jstrs(self.TABLE_LABEL) + J.jstrs(tableName))) + J.jstrs(self.BACKUP_SUCCESS))
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4("Backup Table Failed\nSQL Statement", self, self.METHOD_BACKUP_TABLE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
        return (J.jstrs((J.jstrs(self.TABLE_LABEL) + J.jstrs(tableName))) + J.jstrs(" Backup Failed"))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

func restoreTable_2(abSqlTable, portion):
    var tableName = abSqlTable.getTableName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    while true:
        var path = (J.jstrs(URLGLOBALS.getMainPath_0()) + J.jstrs(PATH_GLOBALS.getInstance_0().BACKUP_PATH))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var current = J.d_intValue_0(portion.getCurrent_0())
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (current == 0):
            if Directory.create_1(AbPath.new().jinit_AbPath_1(path)):
                if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
                    self.logUtil.putF_3((J.jstrs(self.ERROR_CREATING) + J.jstrs(path)), self, self.METHOD_RESTORE_TABLE)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var backupFile = AbFile.createAbFile_2(path, (J.jstrs(tableName) + J.jstrs(self.EXTENSION)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var bufferedLineReader = BufferedLineReader.new().jinit_BufferedLineReader_1(backupFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var size = bufferedLineReader.getSize_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var section = ((size / J.d_intValue_0(portion.getTotal_0())) + 1)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var start = (section * current)
        var end = (start + section)
        if (end > size):
            end = size
        var stringBuffer = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.TOTAL_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(size)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.SECTION_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(start)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.DASH)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(end)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGING):
            self.logUtil.putF_3(J.d_toString_0(stringBuffer), self, self.METHOD_RESTORE_TABLE)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        bufferedLineReader.readUpToLines_1(start)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var line = self.stringUtil.EMPTY_STRING
        while ((bufferedLineReader.getCurrent_0() < end) and bufferedLineReader.ready_0()):
            line = bufferedLineReader.readLine_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (J.s_length_0(line) > 1):
                abSqlTable.executeSQLStatement_1(line)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.commonSeps.SPACE)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.TABLE_LABEL)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(tableName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        stringBuffer.append_1(self.PORTION_RESTORED)
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN75958 = J.d_toString_0(stringBuffer)
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN75958
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().SQLLOGGINGERROR):
            self.logUtil.put_4("Restore Table Failed\nSQL Statement", self, self.METHOD_RESTORE_TABLE, e)
            if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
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
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

