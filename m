Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932341;
	b=mpIsjxdZOKIAOPgmdHGXTlBb19Bw6pzPv55y6goIMd3d7HspYr8BNfmxSkHY9x+hW6Xx
	 3p3e3XfIJcgrzJNyPZQyEppbRYO7AgTKiu4fWDn/crjtUdhPs5pOBClR2KcNW93cI0E3O
	 js7L/m8eOOk4Fm600m9IYEg5VBbn8ZUKvzI6Tb1gwrja6XlPj4jvj94bKhlkYF8EQinhU
	 W8y+9H2Xr0VdfUi4JKocsyYQSGm+JoPcjdBNVfT9rML4X63ZOmV1A6e9W0dBFlToB7r5g
	 VQHjcSBR0xrWGdVqCieYvklneRsRHUeH7zFFt0CejaM/2FbKkD5UKCzlEbLBz1lR4Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932341;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=jHNLFbz74S4pgP7D+8xjCHIysIcnMj9KNUGkCfM8bsQ=;
	b=RIqHf8l12cci4B+PNPbRn+XRrV2BdVTukx1bugw7QAWkQlJx5mNoyZr24MJNuomVksBg
	 Hkz0Bly2ZT7FStVF5ozTUartwrtFenAveFbJcjNWngJYR/VRf9nBnjZqxiGV0xR4dTGwF
	 1szeKuVZAkyT+fpPaP0Rob5XwfA9FXe/K1g+1tCiuYI2rc3PovlAjlR9DfHYF7uMBLOnU
	 71tXoCp5G/RsmMGyMEP7HazVksZLw/6kHNCt3xqC+qILGXRZm3FbUH0F0xUTfNCPfjPdf
	 KNwVNnsjDuZonzfL5lmOs4fsdj7EFzDogEiAYNETLHYKtEDS0pbIV3Lb1OAVUimwdmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2tjRIFO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231D2606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:39:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q2tjRIFO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A3011F000D9
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:39:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932340;
	bh=jHNLFbz74S4pgP7D+8xjCHIysIcnMj9KNUGkCfM8bsQ=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=Q2tjRIFOqyVbo1hkv1P0MiT+0HK1chSFn90QbNUXsbXvF0SfajFGuRsSyu7A1tYq1
	 LFOEuuZLDLND07DXrbuxEYX3yM8STl7wSGAoN3ww0WI87f/ADvgLRGjzNViR93fhYj
	 Z59RT2SvZ3LG4OSNagKP+xEwTWi3pZGeENSSDeuZnDUilc3VuAngEXdn9KPeS5slzZ
	 2JR2fnLIc8OG9WG0IpBGnmL4VNDKZPn1oRd1bQO98AMwpOqIn+Klho6bOxGm1i/Zre
	 d7EgVe7prdx6pNwA9P0RvC3asgrDab3ekJDsP8VWpE/a+LK/8fSgmR9n0E++cU2DYn
	 I6jMXkfNNml6A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 6/7] selftests: net: msg_zerocopy: add mptcp support
Date: Tue, 22 Dec 2026 17:38:49 +0800
Message-ID: <fe4c76fbc1f6e65e9f436656e634556ab51489c0.1797932095.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797932095.git.geliang@kernel.org>
References: <cover.1797932095.git.geliang@kernel.org>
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

Add "mptcp" and "check" modes. "mptcp" runs the test over MPTCP,
with a fallback IPPROTO_MPTCP definition. "check" probes MPTCP and
SO_ZEROCOPY support: skip on unsupported-feature errnos, fail
otherwise. Missing completions now fail the MPTCP test.

The default suite runs MPTCP over IPv4 and IPv6, probing inside the
test namespace. MPTCP skips are tolerated; failures take precedence.

Like TCP, MPTCP skips the unconnected tx-only test. TCP and MPTCP
run an extra zerocopy round with SG off. If ethtool fails, the round
is skipped, or failed when MSG_ZEROCOPY_REQUIRE_SG_OFF=1.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/msg_zerocopy.c  | 47 +++++++++++++++--
 tools/testing/selftests/net/msg_zerocopy.sh | 58 +++++++++++++++++++--
 2 files changed, 98 insertions(+), 7 deletions(-)

diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
index 1d5d3c4e7e87..13515b8e886b 100644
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
@@ -470,7 +477,7 @@ static void do_recv_completions(int fd, int domain)
 }
 
 /* Wait for all remaining completions on the errqueue */
-static void do_recv_remaining_completions(int fd, int domain)
+static void do_recv_remaining_completions(int fd, int domain, int protocol)
 {
 	int64_t tstop = gettimeofday_ms() + cfg_waittime_ms;
 
@@ -480,9 +487,12 @@ static void do_recv_remaining_completions(int fd, int domain)
 			do_recv_completions(fd, domain);
 	}
 
-	if (completions < expected_completions)
+	if (completions < expected_completions) {
 		fprintf(stderr, "missing notifications: %lu < %lu\n",
 			completions, expected_completions);
+		if (protocol == IPPROTO_MPTCP)
+			exitcode = KSFT_FAIL;
+	}
 }
 
 static void do_tx(int domain, int type, int protocol)
@@ -567,7 +577,7 @@ static void do_tx(int domain, int type, int protocol)
 	} while (gettimeofday_ms() < tstop);
 
 	if (cfg_zerocopy)
-		do_recv_remaining_completions(fd, domain);
+		do_recv_remaining_completions(fd, domain, protocol);
 
 	if (close(fd))
 		error(1, errno, "close");
@@ -798,6 +808,33 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 }
 
+static void check_mptcp_support(int family, bool zerocopy)
+{
+	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
+	int val = 1;
+	int err;
+
+	if (fd == -1) {
+		/* Kernels predating MPTCP reject protocol 262 with EINVAL. */
+		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT ||
+		    errno == ENOPROTOOPT || errno == EINVAL)
+			exit(KSFT_SKIP);
+		error(KSFT_FAIL, errno, "socket MPTCP");
+	}
+	if (zerocopy) {
+		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
+			       &val, sizeof(val))) {
+			err = errno;
+			close(fd);
+			if (err == EOPNOTSUPP || err == ENOPROTOOPT)
+				exit(KSFT_SKIP);
+			error(KSFT_FAIL, err, "setsockopt SO_ZEROCOPY");
+		}
+	}
+	close(fd);
+	exit(0);
+}
+
 int main(int argc, char **argv)
 {
 	const char *cfg_test;
@@ -820,6 +857,10 @@ int main(int argc, char **argv)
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
index 28178a38a4e7..9d3a51ea75df 100755
--- a/tools/testing/selftests/net/msg_zerocopy.sh
+++ b/tools/testing/selftests/net/msg_zerocopy.sh
@@ -2,9 +2,12 @@
 #
 # Send data between two processes across namespaces
 # Run twice: once without and once with zerocopy
+# For TCP and MPTCP, repeat the zerocopy test with SG off when possible.
 
 set -e
 
+source "$(dirname "$0")/lib.sh"
+
 readonly DEV="veth0"
 readonly DUMMY_DEV="dummy0"
 readonly DEV_MTU=65535
@@ -32,13 +35,21 @@ if [[ "$#" -eq "0" ]]; then
 	$0 4 udp -t 1 || ret=1
 	$0 6 udp -t 1 || ret=1
 
-	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
+	rc=0
+	$0 4 mptcp -t 1 || rc=$?
+	[[ "${rc}" == "0" || "${rc}" == "${ksft_skip}" ]] || ret=1
+
+	rc=0
+	$0 6 mptcp -t 1 || rc=$?
+	[[ "${rc}" == "0" || "${rc}" == "${ksft_skip}" ]] || ret=1
+
+	[[ "$ret" == "0" ]] && echo "OK. All executed tests passed"
 	exit $ret
 fi
 
 # Argument parsing
 if [[ "$#" -lt "2" ]]; then
-	echo "Usage: $0 [4|6] [tcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
+	echo "Usage: $0 [4|6] [tcp|mptcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
 	exit 1
 fi
 
@@ -94,6 +105,30 @@ trap cleanup EXIT
 ip netns add "${NS1}"
 ip netns add "${NS2}"
 
+if [[ "${TXMODE}" == "mptcp" ]]; then
+	rc=0
+	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 check || rc=$?
+	if [[ "${rc}" == "${ksft_skip}" ]]; then
+		echo "SKIP: MPTCP IPv${IP} tests (MPTCP not supported)"
+		exit "${ksft_skip}"
+	fi
+	if [[ "${rc}" != "0" ]]; then
+		echo "FAIL: MPTCP IPv${IP} probe error (${rc})"
+		exit 1
+	fi
+
+	rc=0
+	ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 -z check || rc=$?
+	if [[ "${rc}" == "${ksft_skip}" ]]; then
+		echo "SKIP: MPTCP IPv${IP} tests (SO_ZEROCOPY not supported)"
+		exit "${ksft_skip}"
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
@@ -143,8 +178,8 @@ do_test() {
 		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
 	wait
 
-	# next test is unconnected tx to dummy0, cannot exercise with tcp
-	[[ "${TXMODE}" == "tcp" ]] && return
+	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
+	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return
 
 	# tx-only test: send out dummy0
 	# packets leaving the host are not copied,
@@ -158,4 +193,19 @@ do_test() {
 do_test "${EXTRA_ARGS}"
 do_test "-z ${EXTRA_ARGS}"
 
+if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
+	# Exercise transmit without device SG. Software GSO can still set
+	# NETIF_F_SG in sk_route_caps for TCP and MPTCP subflows.
+	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
+	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
+		echo -e "\nipv${IP} ${TXMODE} sg off\n"
+		do_test "-z ${EXTRA_ARGS}"
+	elif [[ "${MSG_ZEROCOPY_REQUIRE_SG_OFF:-}" == "1" ]]; then
+		echo "FAIL: sg off round (ethtool failed to disable SG)"
+		ret=$ksft_fail
+	else
+		echo "SKIP: sg off round (ethtool failed to disable SG)"
+	fi
+fi
+
 [[ "$ret" == "0" ]] && echo "OK"
-- 
2.55.0

