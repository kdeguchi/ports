PORTNAME=	hazkey-community
DISTVERSION=	0.2.51
PORTREVISION=	0
CATEGORIES=	japanese textproc
MASTER_SITES=	https://kdeguchi.lsv.jp/download/:swiftpackages
DISTFILES=	${PORTNAME}-${DISTVERSION}-swift-packages${EXTRACT_SUFX}:swiftpackages

MAINTAINER=	kdeguchi@sz.tokoha-u.ac.jp
COMMENT=	Custom extenstion of Hazkey input method for Fcitx5 and IBus
WWW=		https://github.com/presire/hazkey-community

LICENSE=	MIT
LICENSE_FILE=	${WRKSRC}/LICENSE

BUILD_DEPENDS=	git:devel/git \
		glslc:graphics/shaderc \
		${LOCALBASE}/swift6/usr/local/bin/swift:lang/swift6 \
		${LOCALBASE}/share/cmake/SPIRV-Headers/SPIRV-HeadersConfig.cmake:graphics/spirv-headers

LIB_DEPENDS=	libprotobuf-lite.so:devel/protobuf \
		libabsl_base.so:devel/abseil \

OPTIONS_DEFINE=	VULKAN
OPTIONS_MULTI=	IME
OPTIONS_MULTI_IME=	FCITX5 IBUS
OPTIOND_DEFAULT=	FCITX5 VULKAN
OPTIONS_SUB=	yes

FCITX5_DESC=	Support Fcitx5
IBUS_DESC=	Support IBUS

FCITX5_CMAKE_BOOL=	ENABLE_FCITX5
FCITX5_LIB_DEPENDS=	libFcitx5Core.so:textproc/fcitx5

IBUS_CMAKE_BOOL=	ENABLE_IBUS
IBUS_LIB_DEPENDS=	libibus-1.0.so:textproc/ibus

VULKAN_CMAKE_BOOL=	GGML_VULKAN
VULKAN_BUILD_DEPENDS=	vulkan-headers>0:graphics/vulkan-headers
VULKAN_LIB_DEPENDS=	libvulkan.so:graphics/vulkan-loader

USES=		cmake gettext-tools gl qt:6

USE_GITHUB=	yes
GH_ACCOUNT=	presire
GH_TAGNAME=	v${DISTVERSION}-community
GH_TUPLE=	presire:hazkey-address-dictionary:000d837e040dfa00ddc2e0a0007e9b25f0818665:hazkey_address_dictionary/hazkey-address-dictionary \
		presire:hazkey-engineering-dictionary:0026dfd56692c26d2c46e7c5058c4d803972d420:hazkey_engineering_dictionary/hazkey-engineering-dictionary \
		azooKey:azooKey_dictionary_storage:b96b78357d5697eea1809850aad0a8032995aa65:azooKey_dictionary_storage/hazkey-server/azooKey_dictionary_storage \
		azooKey:azooKey_emoji_dictionary_storage:eb15a8d1ea7c0688932d468024e62aa9c2d961c4:azooKey_emoji_dictionary_storage/hazkey-server/azooKey_emoji_dictionary_storage \
		7ka-hiira:llama.cpp:c9984071a7545b8c9bd1696877ef3acb9ac97b66:llama_cpp/hazkey-server/llama.cpp

USE_GL=		gl opengl
USE_QT=		base tools:build

BINARY_ALIAS=	swift=${LOCALBASE}/swift6/usr/local/bin/swift

SUB_FILES=	pkg-message hazkey-community

.include <bsd.port.options.mk>

.if ${PORT_OPTIONS:MFCITX5} && ${PORT_OPTIONS:MIBUS}
PKGNAMEPREFIX:=	${PKGNAMEPREFIX:C/ja-/ja-fcitx5+ibus-/}
.elif ${PORT_OPTIONS:MFCITX5}
PKGNAMEPREFIX:=	${PKGNAMEPREFIX:C/ja-/ja-fcitx5-/}
.elif ${PORT_OPTIONS:MIBUS}
PKGNAMEPREFIX:=	${PKGNAMEPREFIX:C/ja-/ja-ibus-/}
.endif

post-extract:
	@${MKDIR} ${WRKDIR}/.build/hazkey-server/swift-build
	@${MV} ${WRKDIR}/swift-packages-cache/* \
		${WRKDIR}/.build/hazkey-server/swift-build

post-patch:
	@${REINPLACE_CMD} -E 's/os\(Linux\) \|\| os\(Windows\)/& || os(FreeBSD)/' \
		${WRKDIR}/.build/hazkey-server/swift-build/checkouts/AzooKeyKanaKanjiConverter/Package.swift

pre-build:
	@${FIND} ${WRKSRC} -name '*.orig' -delete

post-install:
	@${RM} ${STAGEDIR}${PREFIX}/bin/${PORTNAME}-settings
	@${RLN} ${STAGEDIR}${PREFIX}/lib/${PORTNAME}/${PORTNAME}-settings \
		${STAGEDIR}${PREFIX}/bin/${PORTNAME}-settings
	@${STRIP_CMD} ${STAGEDIR}${PREFIX}/lib/${PORTNAME}/${PORTNAME}-server \
		${STAGEDIR}${PREFIX}/lib/${PORTNAME}/libllama/*.so \
		${STAGEDIR}${PREFIX}/lib/${PORTNAME}/libllama/backends/*.so
	${INSTALL_SCRIPT} ${WRKDIR}/hazkey-community ${STAGEDIR}${PREFIX}/bin

#
# target(s) for port maintainer(s)
#
make-swift-packages-cache: extract
	@${MKDIR} ${WRKDIR}/swift-packages-cache
	@cd ${WRKSRC}/hazkey-server && \
	${SETENV} ${MAKE_ENV} ${LOCALBASE}/swift6/usr/local/bin/swift package \
		--scratch-path=${WRKDIR}/swift-packages-cache \
		resolve
	@${TAR} -czf ${WRKDIR}/${PORTNAME}-${DISTVERSION}-swift-packages${EXTRACT_SUFX} \
		-C ${WRKDIR} swift-packages-cache

update-swift-packages-cache: make-swift-packages-cache
	@${CP} ${WRKDIR}/${PORTNAME}-${DISTVERSION}-swift-packages${EXTRACT_SUFX} ${DISTDIR}
	@${MAKE} makesum

.include <bsd.port.mk>
