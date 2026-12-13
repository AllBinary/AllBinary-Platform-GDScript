# Generated Code Do Not Modify
# package org.allbinary
class_name AllBinaryAndroidGameInitializationUtil
extends JObject

const jinterfaces_AllBinaryAndroidGameInitializationUtil = " "
const jclassname_AllBinaryAndroidGameInitializationUtil = "org.allbinary.AllBinaryAndroidGameInitializationUtil"

func jfields_AllBinaryAndroidGameInitializationUtil():
    return self

func jinit_AllBinaryAndroidGameInitializationUtil_0():
    super.jinit_JObject_0()
    self.jfields_AllBinaryAndroidGameInitializationUtil()
    return self

static func init_0():
    var resourceUtil = ResourceUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var androidResources = AndroidResources.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var licenseInitInfoUtil = LicenseInitInfoUtil.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    resourceUtil.addResource_2(licenseInitInfoUtil.INITFILENAME, Integer.valueOf_1(androidResources.raw.licenseinitdata))
    if JThrowable.any_pending and JThrowable.pending != null: return
    resourceUtil.addResource_2(PartnerIdentifierFileUtil.getInstance_0().FILE_NAME, Integer.valueOf_1(androidResources.raw.partner))
    if JThrowable.any_pending and JThrowable.pending != null: return
    resourceUtil.addResource_2(licenseInitInfoUtil.ABOUT, Integer.valueOf_1(androidResources.raw.about))
    if JThrowable.any_pending and JThrowable.pending != null: return

