# Generated Code Do Not Modify
# package org.allbinary.game.input
class_name AndroidAPI1KeyFactory
extends AndroidKeyFactory

const jinterfaces_AndroidAPI1KeyFactory = " "
const jclassname_AndroidAPI1KeyFactory = "org.allbinary.game.input.AndroidAPI1KeyFactory"
static var instance = null
static func jget_instance():
    jclinit_AndroidAPI1KeyFactory()
    return instance
static func jset_instance(value):
    jclinit_AndroidAPI1KeyFactory()
    instance = value
    return value

static var jclinitstate_AndroidAPI1KeyFactory = false
static func jclinit_AndroidAPI1KeyFactory():
    if jclinitstate_AndroidAPI1KeyFactory:
        return
    jclinitstate_AndroidAPI1KeyFactory = true
    instance = NullUtil.getInstance_0().NULL_OBJECT

func jfields_AndroidAPI1KeyFactory():
    return self

static func getInstance_0():
    jclinit_AndroidAPI1KeyFactory()
    if J.jsame(AndroidAPI1KeyFactory.instance, NullUtil.getInstance_0().NULL_OBJECT):
        AndroidAPI1KeyFactory.instance = AndroidAPI1KeyFactory.new().jinit_AndroidAPI1KeyFactory_0()
        if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return AndroidAPI1KeyFactory.instance

func jinit_AndroidAPI1KeyFactory_0():
    jclinit_AndroidAPI1KeyFactory()
    super.jinit_AndroidKeyFactory_0()
    self.jfields_AndroidAPI1KeyFactory()
    pass
    return self

