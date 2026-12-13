# Generated Code Do Not Modify
# package org.allbinary.logic.system.hardware.components.linux
class_name CpuInfo
extends JObject

const jinterfaces_CpuInfo = " "
const jclassname_CpuInfo = "org.allbinary.logic.system.hardware.components.linux.CpuInfo"
var name = null
static var PROCESSOR = null
static func jget_PROCESSOR():
    jclinit_CpuInfo()
    return PROCESSOR
static func jset_PROCESSOR(value):
    jclinit_CpuInfo()
    PROCESSOR = value
    return value
static var VENDORID = null
static func jget_VENDORID():
    jclinit_CpuInfo()
    return VENDORID
static func jset_VENDORID(value):
    jclinit_CpuInfo()
    VENDORID = value
    return value
static var CPUFAMILY = null
static func jget_CPUFAMILY():
    jclinit_CpuInfo()
    return CPUFAMILY
static func jset_CPUFAMILY(value):
    jclinit_CpuInfo()
    CPUFAMILY = value
    return value
static var MODEL = null
static func jget_MODEL():
    jclinit_CpuInfo()
    return MODEL
static func jset_MODEL(value):
    jclinit_CpuInfo()
    MODEL = value
    return value
static var MODELNAME = null
static func jget_MODELNAME():
    jclinit_CpuInfo()
    return MODELNAME
static func jset_MODELNAME(value):
    jclinit_CpuInfo()
    MODELNAME = value
    return value
static var STEPPING = null
static func jget_STEPPING():
    jclinit_CpuInfo()
    return STEPPING
static func jset_STEPPING(value):
    jclinit_CpuInfo()
    STEPPING = value
    return value
static var CPUMHZ = null
static func jget_CPUMHZ():
    jclinit_CpuInfo()
    return CPUMHZ
static func jset_CPUMHZ(value):
    jclinit_CpuInfo()
    CPUMHZ = value
    return value
static var CACHESIZE = null
static func jget_CACHESIZE():
    jclinit_CpuInfo()
    return CACHESIZE
static func jset_CACHESIZE(value):
    jclinit_CpuInfo()
    CACHESIZE = value
    return value
static var FDIVBUG = null
static func jget_FDIVBUG():
    jclinit_CpuInfo()
    return FDIVBUG
static func jset_FDIVBUG(value):
    jclinit_CpuInfo()
    FDIVBUG = value
    return value
static var HLTBUG = null
static func jget_HLTBUG():
    jclinit_CpuInfo()
    return HLTBUG
static func jset_HLTBUG(value):
    jclinit_CpuInfo()
    HLTBUG = value
    return value
static var F00FBUG = null
static func jget_F00FBUG():
    jclinit_CpuInfo()
    return F00FBUG
static func jset_F00FBUG(value):
    jclinit_CpuInfo()
    F00FBUG = value
    return value
static var COMABUG = null
static func jget_COMABUG():
    jclinit_CpuInfo()
    return COMABUG
static func jset_COMABUG(value):
    jclinit_CpuInfo()
    COMABUG = value
    return value
static var FPU = null
static func jget_FPU():
    jclinit_CpuInfo()
    return FPU
static func jset_FPU(value):
    jclinit_CpuInfo()
    FPU = value
    return value
static var FPUEXCEPTION = null
static func jget_FPUEXCEPTION():
    jclinit_CpuInfo()
    return FPUEXCEPTION
static func jset_FPUEXCEPTION(value):
    jclinit_CpuInfo()
    FPUEXCEPTION = value
    return value
static var CPUIDLEVEL = null
static func jget_CPUIDLEVEL():
    jclinit_CpuInfo()
    return CPUIDLEVEL
static func jset_CPUIDLEVEL(value):
    jclinit_CpuInfo()
    CPUIDLEVEL = value
    return value
static var WP = null
static func jget_WP():
    jclinit_CpuInfo()
    return WP
static func jset_WP(value):
    jclinit_CpuInfo()
    WP = value
    return value
static var FLAGS = null
static func jget_FLAGS():
    jclinit_CpuInfo()
    return FLAGS
static func jset_FLAGS(value):
    jclinit_CpuInfo()
    FLAGS = value
    return value
static var BOGOMIPS = null
static func jget_BOGOMIPS():
    jclinit_CpuInfo()
    return BOGOMIPS
static func jset_BOGOMIPS(value):
    jclinit_CpuInfo()
    BOGOMIPS = value
    return value

static var jclinitstate_CpuInfo = false
static func jclinit_CpuInfo():
    if jclinitstate_CpuInfo:
        return
    jclinitstate_CpuInfo = true
    PROCESSOR = CpuInfo.new().jinit_CpuInfo_1("processor")
    VENDORID = CpuInfo.new().jinit_CpuInfo_1("vendor_id")
    CPUFAMILY = CpuInfo.new().jinit_CpuInfo_1("cpu family")
    MODEL = CpuInfo.new().jinit_CpuInfo_1("model")
    MODELNAME = CpuInfo.new().jinit_CpuInfo_1("model name")
    STEPPING = CpuInfo.new().jinit_CpuInfo_1("stepping")
    CPUMHZ = CpuInfo.new().jinit_CpuInfo_1("cpu MHz")
    CACHESIZE = CpuInfo.new().jinit_CpuInfo_1("cache size")
    FDIVBUG = CpuInfo.new().jinit_CpuInfo_1("fdiv_bug")
    HLTBUG = CpuInfo.new().jinit_CpuInfo_1("hlt_bug")
    F00FBUG = CpuInfo.new().jinit_CpuInfo_1("f00f_bug")
    COMABUG = CpuInfo.new().jinit_CpuInfo_1("coma_bug")
    FPU = CpuInfo.new().jinit_CpuInfo_1("fpu")
    FPUEXCEPTION = CpuInfo.new().jinit_CpuInfo_1("fpu_exception")
    CPUIDLEVEL = CpuInfo.new().jinit_CpuInfo_1("cache size")
    WP = CpuInfo.new().jinit_CpuInfo_1("yes")
    FLAGS = CpuInfo.new().jinit_CpuInfo_1("flags")
    BOGOMIPS = CpuInfo.new().jinit_CpuInfo_1("bogomips")

func jfields_CpuInfo():
    return self

func jinit_CpuInfo_1(name):
    jclinit_CpuInfo()
    super.jinit_JObject_0()
    self.jfields_CpuInfo()
    self.name = name
    return self

func toString_0():
    return self.name

