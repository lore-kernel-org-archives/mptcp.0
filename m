Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818957;
	b=uyyiZCigpeQd5vsgTOASu139CqVGYYjwrSx1Fq2shUlS209kqwkGm3j5b1tmC89PeFmU
	 UHMmA6FwF4IvilN7sw43Ju+3vsyliJ5j6ZK7InVFgb8dS3jXzpvQd8mmEizclbkmK2Reu
	 kBQ7/nD5FGD2vArIRDFsceENhw7mmJH8iBDF7kuIQ0pIDiWYawNmWtN03/k7Mjgdw1boY
	 tn42Znylu5nlCvFAQy6X51/Eu+CwadRdZj00ldS/7zYDmiH+h1ZBhKs7OJ8lH2tWDk7bC
	 tqx/LqT5SX8I7BkDZSObYcON8pgBMs61hNeMeZJUhz0V22mQeAE6wwtGhzelM81zVcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818957;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=iDnCLh++uoIaBiQC3dAGa5haDwr6tE13FrFkc52pn9Y=;
	b=Diobc7oBCzmuT/cTDJcPVJ+8F3bEuZe5+Lv9mRZsRbz/pg1FmjI/wLJdSyIuPL3BQN3a
	 +nbnx4IIoYz9MjXvxHLHUs4Z5RsiqAGZ4h60AQfwJVaMGa+MP/EpuKPvruMQkar/iayi4
	 KXb+F2hIC1IVWPExWw+ESaPz79/1SxatWUPUISOyGMMj8UFCWXj4fZPWyzWQi5wTIUYDW
	 f3tlFUFuhNsDV1T9rLkOnEmrVi6uXsA06KHEVhzLmBPXahcqO2epMq2Kv69QEro6GeQjA
	 g3CuOKZSW5m/CGld+Yytid7qgZxLAhNvf9AAnufhHUFST0N06LmNGPLkKidRjWS3l7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njHjMU3a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD88D606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=njHjMU3a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 111B01F000E8
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818957;
	bh=iDnCLh++uoIaBiQC3dAGa5haDwr6tE13FrFkc52pn9Y=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=njHjMU3a/WG+6DBjz5ttJ8wEByvXx0NE4aXLAd7fy22NmvUYHZes9+AMK/R8rQSRE
	 F694G5apBpb01q7/NVnyJ0gXNPz4t5js3EHrpuv3wyfRpzE00HZyM0w2XGKtr7vlDE
	 cwrbJRa/IpEMXmmyW4jYIImVKhOEYA8UcH9M3ihILckYcvlhLgDgmQfqjpvSodQ4nC
	 hT8WSD3RNhXkhcqcSk7dBoUbPHTPlXm/y3OkGZkhajyLb+evl/SDpM/8T9sBrtZkpQ
	 XimcDZdsSIBRDDmsm2o7SGsbpHMNEkOVAT+eXuyfcoUC/A4Uzgv2sC1kdF3w+IJU6b
	 /fRZHdgluFQ/g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 6/7] selftests: net: msg_zerocopy: add mptcp support
Date: Mon, 21 Dec 2026 10:09:04 +0800
Message-ID: <b9fa11d7a5ec6c4fbf9031421f90be1b4a474624.1797818330.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797818330.git.tanggeliang@kylinos.cn>
References: <cover.1797818330.git.tanggeliang@kylinos.cn>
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
test namespace. Exit 4 is a skip, other failures are errors. The
receiver exit status is now checked.

Like TCP, MPTCP skips the unconnected tx-only test. TCP and MPTCP
run an extra zerocopy round with SG off, skipped if ethtool fails.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/msg_zerocopy.c  | 47 ++++++++++++++-
 tools/testing/selftests/net/msg_zerocopy.sh | 63 ++++++++++++++++++---
 2 files changed, 99 insertions(+), 11 deletions(-)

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
index 28178a38a4e7..ad7236e72da1 100755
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
@@ -27,10 +30,17 @@ readonly path_sysctl_mem="net.core.optmem_max"
 if [[ "$#" -eq "0" ]]; then
 	ret=0
 
-	$0 4 tcp -t 1 || ret=1
-	$0 6 tcp -t 1 || ret=1
-	$0 4 udp -t 1 || ret=1
-	$0 6 udp -t 1 || ret=1
+	for proto in tcp udp mptcp; do
+		for family in 4 6; do
+			"$0" "$family" "$proto" -t 1 && continue
+			rc=$?
+			if [[ "$rc" != "$ksft_skip" ]]; then
+				ret=$ksft_fail
+			elif [[ "$ret" == "$ksft_pass" ]]; then
+				ret=$ksft_skip
+			fi
+		done
+	done
 
 	[[ "$ret" == "0" ]] && echo "OK. All tests passed"
 	exit $ret
@@ -38,7 +48,7 @@ fi
 
 # Argument parsing
 if [[ "$#" -lt "2" ]]; then
-	echo "Usage: $0 [4|6] [tcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
+	echo "Usage: $0 [4|6] [tcp|mptcp|udp|raw|raw_hdrincl|packet|packet_dgram] <args>"
 	exit 1
 fi
 
@@ -94,6 +104,30 @@ trap cleanup EXIT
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
@@ -141,10 +175,10 @@ do_test() {
 	sleep 0.2
 	ip netns exec "${NS1}" "${BIN}" "-${IP}" -i "${DEV}" -t 1 -C 3 \
 		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
-	wait
+	wait "$!" || ret=1
 
-	# next test is unconnected tx to dummy0, cannot exercise with tcp
-	[[ "${TXMODE}" == "tcp" ]] && return
+	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
+	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return
 
 	# tx-only test: send out dummy0
 	# packets leaving the host are not copied,
@@ -158,4 +192,17 @@ do_test() {
 do_test "${EXTRA_ARGS}"
 do_test "-z ${EXTRA_ARGS}"
 
+if [[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]]; then
+	# Exercise transmit without device SG. Software GSO can still set
+	# NETIF_F_SG in sk_route_caps for TCP and MPTCP subflows.
+	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
+	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
+		echo -e "\nipv${IP} ${TXMODE} sg off\n"
+		do_test "-z ${EXTRA_ARGS}"
+	else
+		echo "SKIP: sg off round (ethtool failed to disable SG)"
+		[[ "$ret" == "$ksft_pass" ]] && exit "$ksft_skip"
+	fi
+fi
+
 [[ "$ret" == "0" ]] && echo "OK"
-- 
2.55.0

