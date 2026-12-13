# Generated Code Do Not Modify
# package org.allbinary.image
class_name GameFeatureImageCacheFactory
extends JObject

const jinterfaces_GameFeatureImageCacheFactory = " "
const jclassname_GameFeatureImageCacheFactory = "org.allbinary.image.GameFeatureImageCacheFactory"

func jfields_GameFeatureImageCacheFactory():
    return self

func jinit_GameFeatureImageCacheFactory_0():
    super.jinit_JObject_0()
    self.jfields_GameFeatureImageCacheFactory()
    return self

static func getInstance_0():
    return ImageCacheFactory.getInstance_0()

static func init_0():
    ImageCacheFactory.init_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

static func releaseAll_0():
    ImageCacheFactory.getInstance_0().releaseAll_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

