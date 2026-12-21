PORTNAME=	hazkey-community
DISTVERSION=	0.2.52
PORTREVISION=	0
CATEGORIES=	japanese textproc
MASTER_SITES=	https://kdeguchi.lsv.jp/download/:swiftpackages
DISTFILES=	${PORTNAME}-${DISTVERSION}-swift-packages${EXTRACT_SUFX}:swiftpackages

MAINTAINER=	kdeguchi@sz.tokoha-u.ac.jp
COMMENT?=	Custom extenstion of Hazkey input method
WWW=		https://github.com/presire/hazkey-community

LICENSE=	APACHE20 BSD2CLAUSE LGPL21+ MIT
LICENSE_COMB=	multi
LICENSE_FILE_MIT=	${WRKSRC}/LICENSE
LICENSE_DISTFILES_APACHE20=	${DISTFILE_swiftpackages}
LICENSE_DISTFILES_BSD2CLAUSE=	${DISTFILE_swiftpackages}
LICENSE_DISTFILES_LGPL21+ =	${DISTFILE_swiftpackages}
LICENSE_DISTFILES_MIT=	${DISTFILE_DEFAULT} \
			${DISTFILE_llama_cpp} \
			${DISTFILE_swiftpackages}

BUILD_HC_LIST?=	hazkey_community

BUILD_DEPENDS=	git:devel/git \
		glslc:graphics/shaderc \
		${LOCALBASE}/swift6/usr/local/bin/swift:lang/swift6 \
		${LOCALBASE}/share/cmake/SPIRV-Headers/SPIRV-HeadersConfig.cmake:graphics/spirv-headers

LIB_DEPENDS=	libprotobuf-lite.so:devel/protobuf

.if ${BUILD_HC_LIST:Mhazkey_community} == "hazkey_community"

LICENSE+=	BSD3CLAUSE CC0-1.0 Unicode-3.0
LICENSE_DISTFILES_APACHE20+=	${DISTFILE_azooKey_dictionary_storage} \
				${DISTFILE_hazkey_engineering_dictionary}
LICENSE_DISTFILES_BSD3CLAUSE=	${DISTFILE_azooKey_emoji_dictionary_storage} \
				${DISTFILE_hazkey_engineering_dictionary}
LICENSE_DISTFILES_CC0-1.0=	${DISTFILE_hazkey_engineering_dictionary}
LICENSE_DISTFILES_MIT+=		${DISTFILE_azooKey_emoji_dictionary_storage}
LICENSE_DISTFILES_Unicode-3.0=	${DISTFILE_azooKey_emoji_dictionary_storage}

LIB_DEPENDS+=	libabsl_base.so:devel/abseil

USES=		cmake gl qt:6

USE_GL=		gl opengl
USE_QT=		base tools:build

OPTIONS_DEFINE=	VULKAN
OPTIOND_DEFAULT=	VULKAN
OPTIONS_SUB=	yes

VULKAN_CMAKE_BOOL=	GGML_VULKAN
VULKAN_BUILD_DEPENDS=	vulkan-headers>0:graphics/vulkan-headers
VULKAN_LIB_DEPENDS=	libvulkan.so:graphics/vulkan-loader

CMAKE_OFF=	ENABLE_FCITX5 ENABLE_IBUS

SUB_FILES=	pkg-message hazkey-community

.elif ${BUILD_HC_LIST:Mfcitx5} == "fcitx5"

LIB_DEPENDS+=	libFcitx5Core.so:textproc/fcitx5
RUN_DEPENDS+=	hazkey-community-server:japanese/hazkey-community

USES=		cmake gettext-tools

CMAKE_ON=	ENABLE_FCITX5
CMAKE_OFF=	ENABLE_IBUS

CMAKE_SOURCE_PATH=	${WRKSRC}/fcitx5-hazkey

.elif ${BUILD_HC_LIST:Mibus} == "ibus"

LIB_DEPENDS+=	libabsl_base.so:devel/abseil \
		libibus-1.0.so:textproc/ibus
RUN_DEPENDS+=	hazkey-community-server:japanese/hazkey-community

USES=		cmake gettext-tools gnome

USE_GNOME=	glib20

CMAKE_ON=	ENABLE_IBUS
CMAKE_OFF=	ENABLE_FCITX5

CMAKE_SOURCE_PATH=	${WRKSRC}/ibus-hazkey

.endif

USE_GITHUB=	yes
GH_ACCOUNT=	presire
GH_TAGNAME=	v${DISTVERSION}-community
GH_TUPLE=	presire:hazkey-address-dictionary:000d837e040dfa00ddc2e0a0007e9b25f0818665:hazkey_address_dictionary/hazkey-address-dictionary \
		presire:hazkey-engineering-dictionary:0026dfd56692c26d2c46e7c5058c4d803972d420:hazkey_engineering_dictionary/hazkey-engineering-dictionary \
		azooKey:azooKey_dictionary_storage:b96b78357d5697eea1809850aad0a8032995aa65:azooKey_dictionary_storage/hazkey-server/azooKey_dictionary_storage \
		azooKey:azooKey_emoji_dictionary_storage:eb15a8d1ea7c0688932d468024e62aa9c2d961c4:azooKey_emoji_dictionary_storage/hazkey-server/azooKey_emoji_dictionary_storage \
		7ka-hiira:llama.cpp:e5fd9d027fd9b89845ebe6c5919405966bd65112:llama_cpp/hazkey-server/llama.cpp

BINARY_ALIAS=	swift=${LOCALBASE}/swift6/usr/local/bin/swift

post-extract:
	@${MKDIR} ${WRKDIR}/.build/hazkey-server/swift-build
	@${MV} ${WRKDIR}/swift-packages-cache/* \
		${WRKDIR}/.build/hazkey-server/swift-build

post-patch:
	@${REINPLACE_CMD} -E 's/os\(Linux\) \|\| os\(Windows\)/& || os(FreeBSD)/' \
		${WRKDIR}/.build/hazkey-server/swift-build/checkouts/AzooKeyKanaKanjiConverter/Package.swift

pre-build:
	@${FIND} ${WRKSRC} -name '*.orig' -delete

.if ${BUILD_HC_LIST:Mhazkey_community} == "hazkey_community"
post-install:
	@${RM} ${STAGEDIR}${PREFIX}/bin/${PORTNAME}-settings
	@${RLN} ${STAGEDIR}${PREFIX}/lib/${PORTNAME}/${PORTNAME}-settings \
		${STAGEDIR}${PREFIX}/bin/${PORTNAME}-settings
	@${STRIP_CMD} ${STAGEDIR}${PREFIX}/lib/${PORTNAME}/${PORTNAME}-server \
		${STAGEDIR}${PREFIX}/lib/${PORTNAME}/libllama/*.so \
		${STAGEDIR}${PREFIX}/lib/${PORTNAME}/libllama/backends/*.so
	${INSTALL_SCRIPT} ${WRKDIR}/hazkey-community ${STAGEDIR}${PREFIX}/bin
.endif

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
