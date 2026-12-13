# Generated Code Do Not Modify
# package org.allbinary.servlet
class_name BlisketServletUtil
extends JObject

const jinterfaces_BlisketServletUtil = " "
const jclassname_BlisketServletUtil = "org.allbinary.servlet.BlisketServletUtil"
static var instance = null
static func jget_instance():
    jclinit_BlisketServletUtil()
    return instance
static func jset_instance(value):
    jclinit_BlisketServletUtil()
    instance = value
    return value

static var jclinitstate_BlisketServletUtil = false
static func jclinit_BlisketServletUtil():
    if jclinitstate_BlisketServletUtil:
        return
    jclinitstate_BlisketServletUtil = true
    instance = BlisketServletUtil.new().jinit_BlisketServletUtil_0()

func jfields_BlisketServletUtil():
    return self

func jinit_BlisketServletUtil_0():
    jclinit_BlisketServletUtil()
    super.jinit_JObject_0()
    self.jfields_BlisketServletUtil()
    return self

static func getInstance_0():
    jclinit_BlisketServletUtil()
    return BlisketServletUtil.instance

func init_1(request):
    var urlGlobals = AppUrlGlobals.new().jinit_AppUrlGlobals_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    urlGlobals.setWebappPath_1(request.getServletContext_0().getRealPath_1(AbPathData.getInstance_0().SEPARATOR))
    if JThrowable.any_pending and JThrowable.pending != null: return
    URLGLOBALS.init_1(urlGlobals)
    if JThrowable.any_pending and JThrowable.pending != null: return
    WebappClassLoaderInfo.setLoader_1(J.d_getClass_0(self).getClassLoader_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

