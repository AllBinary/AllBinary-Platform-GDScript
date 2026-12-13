# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name Cpu
extends JObject

const jinterfaces_Cpu = " CpuInterface HardwareComponentInterface "
const jclassname_Cpu = "org.allbinary.logic.system.hardware.components.linux.Cpu"
var logUtil = null
var commonStrings = null
var CPUFILE = "/proc/cpuinfo"
var cpuHashMap = null

func jfields_Cpu():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_Cpu_1(filePath):
    super.jinit_JObject_0()
    self.jfields_Cpu()
    init_1(filePath)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_Cpu_0():
    super.jinit_JObject_0()
    self.jfields_Cpu()
    init_1(self.CPUFILE)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func init_1(filePath):
    var lineNumberReader = null
    while true:
        init_2(lineNumberReader, filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if JThrowable.any_pending and JThrowable.pending != null and (J.jinstanceof(JThrowable.pending, "Exception")):
        var e = JThrowable.take()
        if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
            self.logUtil.put_4(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Cpu Data: ").append_1(toString_0())), self, self.commonStrings.CONSTRUCTOR, e)
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
        JThrowable.jraise(e)
        return
    if JThrowable.any_pending and JThrowable.pending != null: return

func init_2(lineNumberReader, filePath):
    while true:
        var fileReader = FileReader.new().jinit_FileReader_1(filePath)
        if JThrowable.any_pending and JThrowable.pending != null: break
        lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(fileReader)
        if JThrowable.any_pending and JThrowable.pending != null: break
        self.cpuHashMap = StdUtil.getInstance_0().createHashMap_0()
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (lineNumberReader == null):
            var fileVector = SubDirectory.getInstance_0().search_2(filePath, AbFile.createAbFile_1(FilePathData.getInstance_0().PATH_START))
            if JThrowable.any_pending and JThrowable.pending != null: break
            if LogConfigTypes.jget_LOGGING().contains_1(LogConfigTypeFactory.getInstance_0().OS_):
                self.logUtil.putF_3(J.d_toString_0(StringMaker.new().jinit_StringMaker_0().append_1("Cpu File BasicArrayList Size: ").appendint_1(fileVector.size_0())), self, self.commonStrings.CONSTRUCTOR)
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
            if (not fileVector.isEmpty_0()):
                var file = fileVector.get_1(0)
                if JThrowable.any_pending and JThrowable.pending != null: break
                lineNumberReader = LineNumberReader.new().jinit_LineNumberReader_1(FileReader.new().jinit_FileReader_1(file.getPath_0()))
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        if (lineNumberReader != null):
            var nextLine = lineNumberReader.readLine_0()
            if JThrowable.any_pending and JThrowable.pending != null: break
            while (nextLine != null):
                var index = J.s_indexOf_1(nextLine, 58)
                if JThrowable.any_pending and JThrowable.pending != null: break
                if (index >= 0):
                    var key = J.s_substring_2(nextLine, 0, index)
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    var valueIndex = (((int(index + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
                    var value = J.s_substring_2(nextLine, valueIndex, J.s_length_0(nextLine))
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.PROCESSOR)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.PROCESSOR, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.VENDORID)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.VENDORID, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.CPUFAMILY)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.CPUFAMILY, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.MODEL)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.MODEL, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.MODELNAME)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.MODELNAME, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.STEPPING)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.STEPPING, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.CPUMHZ)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.CPUMHZ, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                    if (J.s_indexOf_1(key, J.d_toString_0(CpuInfo.CACHESIZE)) >= 0):
                        self.cpuHashMap.put_2(CpuInfo.CACHESIZE, value)
                        if JThrowable.any_pending and JThrowable.pending != null: break
                    if JThrowable.any_pending and JThrowable.pending != null: break
                if JThrowable.any_pending and JThrowable.pending != null: break
                nextLine = lineNumberReader.readLine_0()
                if JThrowable.any_pending and JThrowable.pending != null: break
            if JThrowable.any_pending and JThrowable.pending != null: break
        if JThrowable.any_pending and JThrowable.pending != null: break
        break
    if true:
        if (lineNumberReader != null):
            lineNumberReader.close_0()
            if JThrowable.any_pending and JThrowable.pending != null: return
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func getProcessor_0():
    return self.cpuHashMap.get_1(CpuInfo.PROCESSOR)

func getVendorId_0():
    return self.cpuHashMap.get_1(CpuInfo.VENDORID)

func getCpuFamily_0():
    return self.cpuHashMap.get_1(CpuInfo.CPUFAMILY)

func getModel_0():
    return self.cpuHashMap.get_1(CpuInfo.MODEL)

func getModelName_0():
    return self.cpuHashMap.get_1(CpuInfo.MODELNAME)

func getStepping_0():
    return self.cpuHashMap.get_1(CpuInfo.STEPPING)

func getCpuSpeed_0():
    return self.cpuHashMap.get_1(CpuInfo.CPUMHZ)

func getCacheSize_0():
    return self.cpuHashMap.get_1(CpuInfo.CACHESIZE)

func compareTo_1_CpuInterface(cpuInterface):
    return true

func compareTo_1_HardwareComponentInterface(componentInterface):
    return true

func toString_0():
    var commonLabels = CommonLabels.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var commonSeps = CommonSeps.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var stringMaker = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.PROCESSOR)).append_1(commonLabels.COLON_SEP).append_1(getProcessor_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.VENDORID)).append_1(commonLabels.COLON_SEP).append_1(getVendorId_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.CPUFAMILY)).append_1(commonLabels.COLON_SEP).append_1(getCpuFamily_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.MODEL)).append_1(commonLabels.COLON_SEP).append_1(getModel_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.MODELNAME)).append_1(commonLabels.COLON_SEP).append_1(getModelName_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.STEPPING)).append_1(commonLabels.COLON_SEP).append_1(getStepping_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.CPUMHZ)).append_1(commonLabels.COLON_SEP).append_1(getCpuSpeed_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(commonSeps.NEW_LINE)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    stringMaker.append_1(J.d_toString_0(CpuInfo.CACHESIZE)).append_1(commonLabels.COLON_SEP).append_1(getCacheSize_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return J.d_toString_0(stringMaker)

