PORTNAME=	hazkey-community
PKGNAMEPREFIX=	ja-fcitx5-
DISTVERSION=	0.2.49
PORTREVISION=	0
CATEGORIES=	japanese textproc
MASTER_SITES=	LOCAL/tagattie/${PORTNAME}:swiftpackages
DISTFILES=	${PORTNAME}-${DISTVERSION}-swift-packages${EXTRACT_SUFX}:swiftpackages

MAINTAINER=	tagattie@FreeBSD.org
COMMENT=	Custom extenstion of Hazkey input method for fcitx5
WWW=		https://github.com/presire/hazkey-community

LICENSE=	MIT
LICENSE_FILE=	${WRKSRC}/LICENSE

BUILD_DEPENDS=	git:devel/git \
		glslc:graphics/shaderc \
		${LOCALBASE}/swift6/usr/local/bin/swift:lang/swift6 \
		${LOCALBASE}/share/cmake/SPIRV-Headers/SPIRV-HeadersConfig.cmake:graphics/spirv-headers
		#vulkan-headers>0:graphics/vulkan-headers \

LIB_DEPENDS=	libprotobuf-lite.so:devel/protobuf \
		libabsl_base.so:devel/abseil \
		libFcitx5Core.so:textproc/fcitx5
		#libvulkan.so:graphics/vulkan-loader \

USES=		cmake gettext-tools gl qt:6

USE_GITHUB=	yes
GH_ACCOUNT=	presire
GH_TAGNAME=	v0.2.49-community
GH_TUPLE=	presire:hazkey-address-dictionary:19f0edad1c02e8ab6e41c391a89d301d48657f7f:hazkey_address_dictionary/hazkey-address-dictionary \
		presire:hazkey-engineering-dictionary:0ca5e2c4e5ac50c0c4d0c0cd2dd5f7ab14fd3df1:hazkey_engineering_dictionary/hazkey-engineering-dictionary \
		azooKey:azooKey_dictionary_storage:b96b78357d5697eea1809850aad0a8032995aa65:azooKey_dictionary_storage/hazkey-server/azooKey_dictionary_storage \
		azooKey:azooKey_emoji_dictionary_storage:eb15a8d1ea7c0688932d468024e62aa9c2d961c4:azooKey_emoji_dictionary_storage/hazkey-server/azooKey_emoji_dictionary_storage \
		7ka-hiira:llama.cpp:1e148afff8ecbe9d2e861c16e967d84954550e75:llama_cpp/hazkey-server/llama.cpp

USE_GL=		gl opengl
USE_QT=		base tools:build

BINARY_ALIAS=	swift=${LOCALBASE}/swift6/usr/local/bin/swift

CMAKE_OFF=	GGML_VULKAN

SUB_FILES=	pkg-message

post-extract:
	@${MKDIR} ${WRKDIR}/.build/hazkey-server/swift-build
	@${MV} ${WRKDIR}/swift-packages-cache/* \
		${WRKDIR}/.build/hazkey-server/swift-build

post-patch:
	@${REINPLACE_CMD} -E 's/os\(Windows\) \|\| os\(Linux\)/& || os(FreeBSD)/' \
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
