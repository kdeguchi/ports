#.if exists(/usr/bin/pkgconf)
#. if defined(BUILD_DEPENDS)
#BUILD_DEPENDS:=	${BUILD_DEPENDS:S@pkgconf>=1.3.0_1:devel/pkgconf@@}
#. endif
#. if defined(RUN_DEPENDS)
#RUN_DEPENDS:=	${RUN_DEPENDS:S@pkgconf>=1.3.0_1:devel/pkgconf@@}
#. endif
#.endif

# Maybe, many ports need this
.if ${.CURDIR:N*/graphics/jbigkit} && ${.CURDIR:N*/security/veracrypt}
USES+=	localbase
.endif

.if ${.CURDIR:M*/devel/msgpack-c*}
CMAKE_ARGS+=	-DCMAKE_INSTALL_LIBDIR=${LOCALBASE}/lib
.endif

.if ${.CURDIR:M*/sysutils/libcdio-paranoia*}
USES+=	iconv
.endif

.if ${.CURDIR:M*/math/lib2geom*}
LIB_DEPENDS:=	${LIB_DEPENDS:S@libboost_thread.so:devel/boost-libs@@}
BUILD_DEPENDS+=	${LOCALBASE}/include/boost/container/small_vector.hpp:devel/boost-libs
.endif

.if ${.CURDIR:M*/devel/llvm*}
LLDB_USES:=	${LLDB_USES:S/lua:53/lua:54/}
.endif

.if ${.CURDIR:M*/security/veracrypt}
USE_WX=	3.2
.endif

#.if ${.CURDIR:M*/emulators/virtualbox-ose-72}
#QT6_USE:=	${QT6_USE:S|tools,|tools:run,|}
#.endif

.if ${.CURDIR:M*/www/deno}
LIB_DEPENDS:=	${LIB_DEPENDS:S@libonig.so:devel/oniguruma@@}
.endif

########################################
# KDE & Qt
########################################
.if defined(USE_KDE) && ${USE_KDE:Mecm}
. if defined(USE_KDE) && ! ${USE_KDE:Mecm\:build}
USE_KDE:=	${USE_KDE:S@ecm@ecm:build@}
. endif
.endif

#.if defined(USE_QT) && ${USE_QT:Mtools}
#. if defined(USE_QT) && ! ${USE_QT:Mtools\:build}
#USE_QT:=	${USE_QT:S@tools@tools:build@}
#. endif
#.endif

########################################
# xorgproto
########################################
.if defined(USES)&& ( ${USES:M*pkgconfig} || ${USES:M*xorg} || ${USES:M*gl} || ${USES:M*gnome})
. if ! ${.CURDIR:M*x11/xorgproto}
USES+=	xorg
USE_XORG+=	xorgproto
USE_XORG:=	${USE_XORG:S@xorgproto:both@xorgproto@}
. endif
.endif

########################################
# pkgconf
########################################
.if ${.CURDIR:M*/graphics/ImageMagick*}
USES:=	${USES:S@pkgconfig:both@pkgconfig@}
.endif

.if ${.CURDIR:M*/devel/p5-ExtUtils-PkgConfig}
USES:=	${USES:S@pkgconfig:both@pkgconfig@}
.endif

.if defined(BUILD_DEPENDS) && ( ${BUILD_DEPENDS:M*graphics/ImageMagick*} || ${BUILD_DEPENDS:M*devel/p5-Glib2} || ${BUILD_DEPENDS:M*devel/p5-ExtUtils-PkgConfig} )
. if ! ${USES:Mpkgconfig}
USES+=	pkgconfig
. endif
.endif

.if defined(LIB_DEPENDS) && ( ${LIB_DEPENDS:M*graphics/ImageMagick*} || ${LIB_DEPENDS:M*devel/p5-Glib2} || ${LIB_DEPENDS:M*devel/p5-ExtUtils-PkgConfig} )
. if ! ${USES:Mpkgconfig}
USES+=	pkgconfig
. endif
.endif

.if defined(RUN_DEPENDS) && ( ${RUN_DEPENDS:M*graphics/ImageMagick*} || ${RUN_DEPENDS:M*devel/p5-Glib2} || ${RUN_DEPENDS:M*devel/p5-ExtUtils-PkgConfig} )
. if ! ${USES:Mpkgconfig}
USES+=	pkgconfig
. endif
.endif

.if ${.CURDIR:M*/devel/dbus}
. if exists(/usr/lib/pam_xdg.so)
MESON_ARGS+=	-Ddbus_session_bus_listen_address=unix:runtime=yes
. endif
.endif

.if defined(USES) && ! ${USES:Mcargo}
NO_SCCACHE=	yes
.endif

.if defined(BUILD_DEPENDS) && ! ${BUILD_DEPENDS:M*\:lang/rust}
NO_SCCACHE=	yes
.endif

#SCRITPTSDIR=	${OVERLAYS:[1]}/Mk/Scripts
