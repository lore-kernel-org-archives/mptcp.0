Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725763;
	b=HpASWPT8/fTQ3AUaflGOhSwYgruS1bShfb/t+nMJVJzhCFnA2sEAwi5K38Lz/rpVY6hL
	 VHWrq/pdG/NnX6j9+1GEkx/jURPOiYiduKwiWznpYX33XK8lBX2UKmfu89zwMoZZtuoSl
	 wfiHrfXNgOgCgIPHuSzInjXKE23QNxOIHcBxO8HwliLX/VQUocY21RDePgopU8pXbC8QD
	 EuK3rTphsbgJKQrKXYa6AFkdhcCT5miiae1Q9kIvYxs/pfrGGXa7TSPWA5WicNJSp/OA0
	 U6kEwCnHO9BJ5RUmIAsCDALwv0/UIse3nkcMVGjgrocLCetv5UMPkdqyQirbMnuPXZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725763;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hzmj7rFMQF7ooe1cAi/4Eb0hPNx4IeUi1J76c4y5PZA=;
	b=mbu7XhX8w3268TD7cw7+pPjWbn/LO1BbR+wbnaCm6rbhmA3vO7GnoQuDpJeSoXFxkl9m
	 Mk0IGheVqt6ef4tvApebmkDHqqa2fw+4OGUY+42qvVko6K9TLGEebeZFTQwm+8dIaoiil
	 wY9aLUXOtZPPyF8/1kqX9TJq6B6I3OacejShwwMJBBT5QRYhyprCpxsgcsXaIZS699ukh
	 b40Vu3AsfN86kgyD9SYtsQGNR5WPtEUyA6Q5pyqYgCGFCOIXXD1Fhb6IRMxQGdB5AfMaD
	 X6nekVcJlG+OQzyWXhbWoH794hVDKM+J9kFwfD5FEVlgAWRq1QBJ4b2xDgzqoXp6e8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWZvjHxh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB11F606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iWZvjHxh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FBC81F00ACA
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725763;
	bh=Hzmj7rFMQF7ooe1cAi/4Eb0hPNx4IeUi1J76c4y5PZA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=iWZvjHxhBFp431xd6VHyjF/UsDUT40Klou3a2VV4ae8QQiqs39mGoDcujoL5jitLA
	 3mVAN7gRUp4vVTJMz/QoOIzEpOcK3AGSVRKV1fdBeM8giOKsjgmJCq4e/eHncQ0Dh8
	 XsDR9mMEI9m4cvIKGOZLHCpNUBBZ37xSoW0lpJjcWD4YdpbRO6BHKGQZSJZM6V2Plc
	 y4YWMNoHztyKSC+pqs+knHuy+ocibfnpUoFg2cizmVsv86MxRgVZ9140hirZqgjp6f
	 kwPl4JpoKBeQRj6fP6B7LHp4YW3BLCIOQNB73O/dyD/BDThZoapTIsJcPFJnceht6A
	 Xj7o7mja2Zubg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 5/6] selftests: net: msg_zerocopy: add MPTCP support
Date: Sun, 20 Dec 2026 08:15:27 +0800
Message-ID: <6af8191fee4eb6f2395eeb354160abfbc4ca42ca.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Geliang Tang <tanggeliang@kylinos.cn>

Add a "mptcp" test mode to run the msg_zerocopy test over MPTCP
sockets, with a fallback definition of IPPROTO_MPTCP for old headers.
Add a "check" mode to probe MPTCP socket creation and SO_ZEROCOPY
setsockopt support. The probe exits with KSFT_SKIP only for
unsupported-feature errnos, saving errno before close(); any other
error exits 1 so real failures are not masked as skips.

msg_zerocopy.sh runs the IPv4 and IPv6 MPTCP tests in the default
suite. The probe runs inside the test namespace, so it does not
depend on net.mptcp.enabled in the caller namespace. The default
suite treats exit 4 as a skip and any other failure as an error.

Like TCP, MPTCP can not do the unconnected tx-only test, so it is
skipped. After the normal rounds, TCP and MPTCP run an extra zerocopy
round with SG turned off on the veth pair to cover the non-SG fallback
path. This round is skipped with a printed reason if ethtool fails.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/msg_zerocopy.c  | 37 ++++++++++++++++
 tools/testing/selftests/net/msg_zerocopy.sh | 48 +++++++++++++++++++--
 2 files changed, 82 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
index 1d5d3c4e7e87..49e864765754 100644
--- a/tools/testing/selftests/net/msg_zerocopy.c
+++ b/tools/testing/selftests/net/msg_zerocopy.c
@@ -5,6 +5,7 @@
  *
  * PF_INET/PF_INET6
  * - SOCK_STREAM
+ * - SOCK_STREAM with IPPROTO_MPTCP
  * - SOCK_DGRAM
  * - SOCK_DGRAM with UDP_CORK
  * - SOCK_RAW
@@ -58,6 +59,8 @@
 #include <unistd.h>
 #include <linux/rds.h>
 
+#include "../kselftest.h"
+
 #ifndef SO_EE_ORIGIN_ZEROCOPY
 #define SO_EE_ORIGIN_ZEROCOPY		5
 #endif
@@ -74,6 +77,10 @@
 #define MSG_ZEROCOPY	0x4000000
 #endif
 
+#ifndef IPPROTO_MPTCP
+#define IPPROTO_MPTCP	262
+#endif
+
 static int  cfg_cork;
 static bool cfg_cork_mixed;
 static int  cfg_cpu		= -1;		/* default: pin to last cpu */
@@ -798,6 +805,32 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 }
 
+static void check_mptcp_support(int family, bool zerocopy)
+{
+	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
+	int val = 1;
+	int err;
+
+	if (fd == -1) {
+		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT ||
+		    errno == ENOPROTOOPT)
+			exit(KSFT_SKIP);
+		exit(1);
+	}
+	if (zerocopy) {
+		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
+			       &val, sizeof(val))) {
+			err = errno;
+			close(fd);
+			if (err == EOPNOTSUPP || err == ENOPROTOOPT)
+				exit(KSFT_SKIP);
+			exit(1);
+		}
+	}
+	close(fd);
+	exit(0);
+}
+
 int main(int argc, char **argv)
 {
 	const char *cfg_test;
@@ -820,6 +853,10 @@ int main(int argc, char **argv)
 		do_test(cfg_family, SOCK_DGRAM, 0);
 	else if (!strcmp(cfg_test, "rds"))
 		do_test(PF_RDS, SOCK_SEQPACKET, 0);
+	else if (!strcmp(cfg_test, "check"))
+		check_mptcp_support(cfg_family, cfg_zerocopy);
+	else if (!strcmp(cfg_test, "mptcp"))
+		do_test(cfg_family, SOCK_STREAM, IPPROTO_MPTCP);
 	else
 		error(1, 0, "unknown cfg_test %s", cfg_test);
 
diff --git a/tools/testing/selftests/net/msg_zerocopy.sh b/tools/testing/selftests/net/msg_zerocopy.sh
index 28178a38a4e7..7ad9ae177b7b 100755
--- a/tools/testing/selftests/net/msg_zerocopy.sh
+++ b/tools/testing/selftests/net/msg_zerocopy.sh
@@ -32,13 +32,21 @@ if [[ "$#" -eq "0" ]]; then
 	$0 4 udp -t 1 || ret=1
 	$0 6 udp -t 1 || ret=1
 
+	rc=0
+	$0 4 mptcp -t 1 || rc=$?
+	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
+
+	rc=0
+	$0 6 mptcp -t 1 || rc=$?
+	[[ "${rc}" == "0" || "${rc}" == "4" ]] || ret=1
+
 	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
 	exit $ret
 fi
 
 # Argument parsing
 if [[ "$#" -lt "2" ]]; then
-	echo "Usage: $0 [4|6] [tcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
+	echo "Usage: $0 [4|6] [tcp|mptcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
 	exit 1
 fi
 
@@ -94,6 +102,30 @@ trap cleanup EXIT
 ip netns add "${NS1}"
 ip netns add "${NS2}"
 
+if [[ "${TXMODE}" == "mptcp" ]]; then
+	rc=0
+	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 check || rc=$?
+	if [[ "${rc}" == "4" ]]; then
+		echo "SKIP: MPTCP IPv${IP} tests (MPTCP not supported)"
+		exit 4
+	fi
+	if [[ "${rc}" != "0" ]]; then
+		echo "FAIL: MPTCP IPv${IP} probe error (${rc})"
+		exit 1
+	fi
+
+	rc=0
+	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 -z check || rc=$?
+	if [[ "${rc}" == "4" ]]; then
+		echo "SKIP: MPTCP IPv${IP} tests (SO_ZEROCOPY not supported)"
+		exit 4
+	fi
+	if [[ "${rc}" != "0" ]]; then
+		echo "FAIL: MPTCP IPv${IP} SO_ZEROCOPY probe error (${rc})"
+		exit 1
+	fi
+fi
+
 # Configure system settings
 ip netns exec "${NS1}" sysctl -w -q "${path_sysctl_mem}=1000000"
 ip netns exec "${NS2}" sysctl -w -q "${path_sysctl_mem}=1000000"
@@ -143,8 +175,8 @@ do_test() {
 		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
 	wait
 
-	# next test is unconnected tx to dummy0, cannot exercise with tcp
-	[[ "${TXMODE}" == "tcp" ]] && return
+	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
+	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return
 
 	# tx-only test: send out dummy0
 	# packets leaving the host are not copied,
@@ -158,4 +190,14 @@ do_test() {
 do_test "${EXTRA_ARGS}"
 do_test "-z ${EXTRA_ARGS}"
 
+if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
+	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
+	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
+		echo -e "\nipv${IP} ${TXMODE} sg off\n"
+		do_test "-z ${EXTRA_ARGS}"
+	else
+		echo "SKIP: sg off round (ethtool failed to disable SG)"
+	fi
+fi
+
 [[ "$ret" == "0" ]] && echo "OK"
-- 
2.55.0

