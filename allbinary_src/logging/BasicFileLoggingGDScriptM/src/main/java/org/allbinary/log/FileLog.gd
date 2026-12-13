# Generated Code Do Not Modify
# package org.allbinary.log
class_name FileLog
extends JObject

const jinterfaces_FileLog = " "
const jclassname_FileLog = "org.allbinary.log.FileLog"
static var stringUtil = null
static func jget_stringUtil():
    jclinit_FileLog()
    return stringUtil
static func jset_stringUtil(value):
    jclinit_FileLog()
    stringUtil = value
    return value
static var logLength = 33000000
static func jget_logLength():
    jclinit_FileLog()
    return logLength
static func jset_logLength(value):
    jclinit_FileLog()
    logLength = value
    return value
static var logPath = "g:\\log\\"
static func jget_logPath():
    jclinit_FileLog()
    return logPath
static func jset_logPath(value):
    jclinit_FileLog()
    logPath = value
    return value
static var extension = null
static func jget_extension():
    jclinit_FileLog()
    return extension
static func jset_extension(value):
    jclinit_FileLog()
    extension = value
    return value
static var fileName = null
static func jget_fileName():
    jclinit_FileLog()
    return fileName
static func jset_fileName(value):
    jclinit_FileLog()
    fileName = value
    return value
static var backupFileName = null
static func jget_backupFileName():
    jclinit_FileLog()
    return backupFileName
static func jset_backupFileName(value):
    jclinit_FileLog()
    backupFileName = value
    return value
static var ORG_ALLBINARY = "org.allbinary: "
static func jget_ORG_ALLBINARY():
    jclinit_FileLog()
    return ORG_ALLBINARY
static func jset_ORG_ALLBINARY(value):
    jclinit_FileLog()
    ORG_ALLBINARY = value
    return value
static var firstTime = true
static func jget_firstTime():
    jclinit_FileLog()
    return firstTime
static func jset_firstTime(value):
    jclinit_FileLog()
    firstTime = value
    return value
static var logFile = null
static func jget_logFile():
    jclinit_FileLog()
    return logFile
static func jset_logFile(value):
    jclinit_FileLog()
    logFile = value
    return value
static var logFileBak = null
static func jget_logFileBak():
    jclinit_FileLog()
    return logFileBak
static func jset_logFileBak(value):
    jclinit_FileLog()
    logFileBak = value
    return value
static var fileOut = null
static func jget_fileOut():
    jclinit_FileLog()
    return fileOut
static func jset_fileOut(value):
    jclinit_FileLog()
    fileOut = value
    return value
static var backupIndex = 0
static func jget_backupIndex():
    jclinit_FileLog()
    return backupIndex
static func jset_backupIndex(value):
    jclinit_FileLog()
    backupIndex = value
    return value

static var jclinitstate_FileLog = false
static func jclinit_FileLog():
    if jclinitstate_FileLog:
        return
    jclinitstate_FileLog = true
    stringUtil = StringUtil.getInstance_0()
    extension = J.jnewstring("dat")
    fileName = J.jnewstring((J.jstrs("log.") + J.jstr(FileLog.extension)))
    backupFileName = J.d_concat_1(FileLog.fileName, ".bak")
    logFile = File.new().jinit_File_2(FileLog.logPath, FileLog.fileName)

func jfields_FileLog():
    return self

func jinit_FileLog_0():
    jclinit_FileLog()
    super.jinit_JObject_0()
    self.jfields_FileLog()
    pass
    return self

static func createLogFile_0():
    jclinit_FileLog()
    while true:
        FileLog.logFile = File.new().jinit_File_2(FileLog.logPath, FileLog.fileName)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (not FileLog.firstTime):
            FileLog.fileOut = BufferedWriter.new().jinit_BufferedWriter_1(FileWriter.new().jinit_FileWriter_1(FileLog.logFile))
            if JThrowable.any_pending and JThrowable.pending != null: break
        else:
            FileLog.firstTime = false
            var raFile = RandomAccessFile.new().jinit_RandomAccessFile_2(FileLog.logFile, "rw")
            if JThrowable.any_pending and JThrowable.pending != null: break
            raFile.seek_1(raFile.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            FileLog.fileOut = BufferedWriter.new().jinit_BufferedWriter_1(FileWriter.new().jinit_FileWriter_1(raFile.getFD_0()))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var canWrite = FileLog.logFile.canWrite_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return canWrite
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        System.out.println_1((J.jstrs("Error Creating Log: ") + J.jstr(e)))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

static func createLogFileBackup_0():
    jclinit_FileLog()
    while true:
        var stringMaker = StringMaker.new().jinit_StringMaker_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.logFileBak = File.new().jinit_File_2(FileLog.logPath, J.d_toString_0(stringMaker.append_1(FileLog.backupFileName).append_1(CommonSeps.getInstance_0().PERIOD).appendint_1(FileLog.backupIndex)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        while FileLog.logFileBak.isFile_0():
            FileLog.backupIndex = J.jint(FileLog.backupIndex + 1)
            stringMaker.delete_2(0, stringMaker.length_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
            FileLog.logFileBak = File.new().jinit_File_2(FileLog.logPath, J.d_toString_0(stringMaker.append_1(FileLog.backupFileName).append_1(CommonSeps.getInstance_0().PERIOD).appendint_1(FileLog.backupIndex)))
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var line = ""
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tmpOut = BufferedWriter.new().jinit_BufferedWriter_1(FileWriter.new().jinit_FileWriter_1(FileLog.logFileBak))
        if JThrowable.any_pending and JThrowable.pending != null: break
        var tmpIn = BufferedReader.new().jinit_BufferedReader_1(FileReader.new().jinit_FileReader_1(FileLog.logFile))
        if JThrowable.any_pending and JThrowable.pending != null: break
        while tmpIn.ready_0():
            line = tmpIn.readLine_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            tmpOut.write_3(line, 0, J.s_length_0(line))
            if JThrowable.any_pending and JThrowable.pending != null: break
            tmpOut.newLine_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        tmpOut.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        tmpOut.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        tmpIn.close_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.logFile.delete_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        return true
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        System.out.println_1((J.jstrs("Error Creating Backup: ") + J.jstr(e)))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        return false
    if JThrowable.any_pending and JThrowable.pending != null: return false

static func put_3_String_Object_String(specialMessage, anyType, functionName):
    jclinit_FileLog()
    return FileLog.put_4_String_Object_String_Throwable(specialMessage, anyType, functionName, null)

static func put_4_String_Object_String_Throwable(specialMessage, anyType, functionName, exception):
    jclinit_FileLog()
    while true:
        if (FileLog.firstTime == true):
            FileLog.createLogFileBackup_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (FileLog.createLogFile_0() == false):
                var jreturnN68909 = J.jnewstring("Log File Creation Error")
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN68909
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var length = J.d_length_0(FileLog.logFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (length > FileLog.logLength):
            if ((not (FileLog.createLogFileBackup_0())) or (FileLog.createLogFile_0() == false)):
                var jreturnN69069 = J.jnewstring("Couldn't Create a Backup file")
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN69069
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var className = J.jnewstring(FileLog.stringUtil.NULL_STRING)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (functionName == null):
            functionName = J.jnewstring(FileLog.stringUtil.NULL_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (specialMessage == null):
            specialMessage = J.jnewstring(FileLog.stringUtil.NULL_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (J.d_getClass_0(anyType).getName_0() != null):
            className = J.jnewstring(J.d_getClass_0(anyType).getName_0())
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.write_3(message, 0, J.s_length_0(message))
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.newLine_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN69608 = J.jnewstring((J.jstr(FileLog.ORG_ALLBINARY) + J.jstrs(message)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN69608
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnewstring((J.jstrs("Error: ") + J.jstr(e)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func put_3_String_String_String(specialMessage, className, functionName):
    jclinit_FileLog()
    return FileLog.put_4_String_String_String_Exception(specialMessage, className, functionName, null)

static func put_4_String_String_String_Exception(specialMessage, className, functionName, exception):
    jclinit_FileLog()
    while true:
        if (FileLog.firstTime == true):
            FileLog.createLogFileBackup_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (FileLog.createLogFile_0() == false):
                var jreturnN70084 = J.jnewstring("Log File Creation Error")
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN70084
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var length = J.d_length_0(FileLog.logFile)
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (length > FileLog.logLength):
            if ((not (FileLog.createLogFileBackup_0())) or (FileLog.createLogFile_0() == false)):
                var jreturnN70244 = J.jnewstring("Couldn't Create a Backup file")
                if JThrowable.any_pending and JThrowable.pending != null: break
                return jreturnN70244
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (functionName == null):
            functionName = J.jnewstring(FileLog.stringUtil.NULL_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (specialMessage == null):
            specialMessage = J.jnewstring(FileLog.stringUtil.NULL_STRING)
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        var message = LogFormatUtil.getInstance_0().get_4(className, functionName, specialMessage, exception)
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.write_3(message, 0, J.s_length_0(message))
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.newLine_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        FileLog.fileOut.flush_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        var jreturnN70633 = J.jnewstring((J.jstr(FileLog.ORG_ALLBINARY) + J.jstrs(message)))
        if JThrowable.any_pending and JThrowable.pending != null: break
        return jreturnN70633
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        return J.jnewstring((J.jstrs("Error: ") + J.jstr(e)))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

static func getFilePath_0():
    jclinit_FileLog()
    return (FileLog.logPath + FileLog.fileName)

