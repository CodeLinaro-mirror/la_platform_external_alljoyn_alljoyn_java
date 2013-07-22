LOCAL_PATH := $(call my-dir)

ALLJOYN_JAVA_SRC_FILES := \
	src/org/alljoyn/bus/AnnotationBusException.java \
	src/org/alljoyn/bus/AuthListener.java \
	src/org/alljoyn/bus/BusAttachment.java \
	src/org/alljoyn/bus/BusException.java \
	src/org/alljoyn/bus/BusListener.java \
	src/org/alljoyn/bus/BusObject.java \
	src/org/alljoyn/bus/BusObjectListener.java \
	src/org/alljoyn/bus/ErrorReplyBusException.java \
	src/org/alljoyn/bus/InterfaceDescription.java \
	src/org/alljoyn/bus/IntrospectionListener.java \
	src/org/alljoyn/bus/KeyStoreListener.java \
	src/org/alljoyn/bus/MarshalBusException.java \
	src/org/alljoyn/bus/MessageContext.java \
	src/org/alljoyn/bus/MsgArg.java \
	src/org/alljoyn/bus/Mutable.java \
	src/org/alljoyn/bus/OnJoinSessionListener.java \
	src/org/alljoyn/bus/PasswordManager.java \
	src/org/alljoyn/bus/ProxyBusObject.java \
	src/org/alljoyn/bus/SecurityViolationListener.java \
	src/org/alljoyn/bus/SessionListener.java \
	src/org/alljoyn/bus/SessionOpts.java \
	src/org/alljoyn/bus/SessionPortListener.java \
	src/org/alljoyn/bus/SignalEmitter.java \
	src/org/alljoyn/bus/Signature.java \
	src/org/alljoyn/bus/Status.java \
	src/org/alljoyn/bus/Variant.java \
	src/org/alljoyn/bus/VariantTypeReference.java \
	src/org/alljoyn/bus/annotation/AccessPermission.java \
	src/org/alljoyn/bus/annotation/BusAnnotation.java \
	src/org/alljoyn/bus/annotation/BusAnnotations.java \
	src/org/alljoyn/bus/annotation/BusInterface.java \
	src/org/alljoyn/bus/annotation/BusMethod.java \
	src/org/alljoyn/bus/annotation/BusProperty.java \
	src/org/alljoyn/bus/annotation/BusSignal.java \
	src/org/alljoyn/bus/annotation/BusSignalHandler.java \
	src/org/alljoyn/bus/annotation/Position.java \
	src/org/alljoyn/bus/annotation/Secure.java \
	src/org/alljoyn/bus/annotation/Signature.java \
	src/org/alljoyn/bus/ifaces/DBusProxyObj.java \
	src/org/alljoyn/bus/ifaces/Introspectable.java \
	src/org/alljoyn/bus/ifaces/Peer.java \
	src/org/alljoyn/bus/ifaces/Properties.java \
	helper/org/alljoyn/bus/ScanResultsReceiver.java \
	helper/org/alljoyn/bus/ScanResultMessage.java \
	helper/org/alljoyn/bus/p2p/WifiDirectAutoAccept.java \
	helper/org/alljoyn/bus/p2p/service/P2pManager.java \
	helper/org/alljoyn/bus/p2p/service/P2pInterface.java \
	helper/org/alljoyn/bus/p2p/service/P2pReceiver.java \
	helper/org/alljoyn/bus/p2p/service/P2pHelperService.java \
	helper/org/alljoyn/bus/AllJoynAndroidExt.java \
	helper/org/alljoyn/bus/alljoyn/DaemonInit.java \


# Rules to build liballjoyn_java.so
include $(CLEAR_VARS)

LOCAL_CPP_EXTENSION := .cc

LOCAL_SDK_VERSION := 9
LOCAL_NDK_STL_VARIANT := gnustl_static

LOCAL_CFLAGS += \
	-DQCC_CPU_ARM \
	-DQCC_OS_ANDROID \
	-DQCC_OS_GROUP_POSIX \
	-D_GLIBCXX_PERMIT_BACKWARD_HASH

LOCAL_C_INCLUDES := \
	external/alljoyn/alljoyn_core/alljoyn_android/alljoyn_android_ext/jni \
	external/alljoyn/alljoyn_core/autogen \
	external/alljoyn/alljoyn_core/autogen/alljoyn \
	external/alljoyn/alljoyn_core/inc \
	external/alljoyn/alljoyn_core/inc/alljoyn \
	external/alljoyn/alljoyn_core/src \
	external/alljoyn/alljoyn_core/daemon \
	external/alljoyn/alljoyn_core/daemon/posix \
	external/alljoyn/alljoyn_core/JSON \
	external/alljoyn/alljoyn_java/jni \
	external/alljoyn/common/inc \
	external/alljoyn/common/inc/qcc \
	external/openssl/include

LOCAL_SRC_FILES := \
	jni/alljoyn_java.cc \
	jni/P2pHelperService.cc \

LOCAL_STATIC_LIBRARIES := liballjoyn_static

LOCAL_SHARED_LIBRARIES := \
	libcrypto \
	libssl \
	liblog

LOCAL_PRELINK_MODULE := false

LOCAL_REQUIRED_MODULES := \
	external/openssl/crypto/libcrypto \
	external/openssl/ssl/libssl

LOCAL_MODULE_TAGS := optional
LOCAL_MODULE := liballjoyn_java

LOCAL_ARM_MODE := arm

include $(BUILD_SHARED_LIBRARY)

# the alljoyn_java.jar library
#==============================================================================

include $(CLEAR_VARS)

LOCAL_MODULE_TAGS := optional

LOCAL_MODULE := alljoyn

LOCAL_SRC_FILES := $(ALLJOYN_JAVA_SRC_FILES)


include $(BUILD_STATIC_JAVA_LIBRARY)
