# Generated Code Do Not Modify
# package org.allbinary.logic.system.loader
class_name SecuredNativeLibraryHelperWrapper
extends NativeLibraryHelperWrapper

const jinterfaces_SecuredNativeLibraryHelperWrapper = " "
const jclassname_SecuredNativeLibraryHelperWrapper = "org.allbinary.logic.system.loader.SecuredNativeLibraryHelperWrapper"
var securedNativeLibraryInterface = null

func jfields_SecuredNativeLibraryHelperWrapper():
    return self

func jinit_SecuredNativeLibraryHelperWrapper_1(securedNativeLibraryInterface):
    super.jinit_NativeLibraryHelperWrapper_1(securedNativeLibraryInterface.getLibraryName_0())
    self.jfields_SecuredNativeLibraryHelperWrapper()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.securedNativeLibraryInterface = securedNativeLibraryInterface
    return self

func unlock_1(abeClientInformation):
    return self.securedNativeLibraryInterface.unlock_1(AbKeys.getInstance_0().getKey_2(abeClientInformation, self.securedNativeLibraryInterface.getName_0()))

