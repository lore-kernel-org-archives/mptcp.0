Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799444;
	b=kO9ED2+9bcBB7wtRWgGw7hGOLtw4erzpcwP7h0pPGr7tx2kqSf22N+B0EZ6BeQ1YrV4L
	 5UHbLZh4MAIrJ437Vkm+TA9B9zZzGxpEJxjKov3Q1otOIabcnK1+oJb9vSvrinYno+4w6
	 Fr9vyKgFWG6ihmZ1uPrVQC2kDSmtu0pEER54sTXridbEc/xkx/8mpD30Ke6skWbnT8Prs
	 ztQ6aYuDq9MKkVUq8qfdV7yU/5PS5hO83peffR8jAMsuhwag5OBmKANka51XbH1yiLF3+
	 D0+ByA8tr+7rVgDL26cKwn80fdp4jxcTFtck9zQi4YFDIAITp7xddB7aYtWuoj+ZREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799444;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=y4iltA2ZHkrtrI2Xi+3xWJ6+darrKdAl3CIVa71GymY=;
	b=wCyxifH50Xfk9JaVlcGrxMHJEB+1kVK+G7zqkr8TYOvTRHz/VFkgc9zD7P+6odH460M8
	 6BxLpzEvmSdy8Z27DC7rxPtfdJQ6/jmjPnjC7OyT2rA+BNPjrVDb4Bf1lEOV7lID+aujf
	 4dcmpKPR2+7uleyPLFISCm4kRphKHbV+2Kt9S/M3D3a+MEjUo0yhjXWS6AeNBISXoucBV
	 7KFWHtjCROy6Otot67B63PS8H5grECj0Xx8PM4Dwp9alKWzrQA7kdHoQ6LXBaJ6UVy9aQ
	 0t4PLx2cktDqi7/J6NhLCfdvWP0/ObIwVFHWJQF1OVe+VlMdHOH6SohKpWxVFU9Evxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZzn6aJX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F424606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eZzn6aJX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B3B1F00A06
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799444;
	bh=y4iltA2ZHkrtrI2Xi+3xWJ6+darrKdAl3CIVa71GymY=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=eZzn6aJXqoQGQIf8KzkqcGyl73/oHX2l8Mk6vmnXo8bcE3TPRptA1zGX5DSxPvoE2
	 4Wm+P9GA+Jo11mvusf/5DyvuGud+zSOiZpztghlfOeDDRL6ib4Kn8ocmz5iQMfsweE
	 /y8AMF6P34tuaLut1wput3Fgp0ciFaQrlNoHU6ONd7doX7TuujjlAB8caN59dYmDZZ
	 bdWzorDrURlrGs5pETHFYHNYv2GJWn7uudcm6jphtR5XUL+903pMmOwvPzvN3U8ZeD
	 8bG7ZGtOPuVmQ7fJIIcs71v0kBfgRNg1Oj+QP03xMx6osmLTVy+HLTpZPiXaCSzahd
	 c6D1vpfNSwROw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 07/10] selftests: net: msg_zerocopy: add MPTCP support
Date: Wed,  9 Dec 2026 14:57:05 +0800
Message-ID: <ee8850999d299fa546b63645f39c172d191bd362.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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
setsockopt support.

msg_zerocopy.sh runs the IPv4 and IPv6 MPTCP tests in the default
suite. The probe runs inside the test namespace, so it does not
depend on net.mptcp.enabled in the caller namespace. If MPTCP or
SO_ZEROCOPY is not supported, the test exits with KSFT_SKIP and
prints the reason. The default suite treats this as a skip, and any
other failure as an error.

Like TCP, MPTCP can not do the unconnected tx-only test, so it is
skipped. After the normal rounds, an extra zerocopy round runs with
SG turned off on the veth pair to cover the non-SG fallback path.
This round is skipped if ethtool fails.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/msg_zerocopy.c  | 27 +++++++++++++++++
 tools/testing/selftests/net/msg_zerocopy.sh | 33 +++++++++++++++++++--
 2 files changed, 57 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
index 1d5d3c4e7e87..8c7567c79198 100644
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
@@ -74,6 +75,10 @@
 #define MSG_ZEROCOPY	0x4000000
 #endif
 
+#ifndef IPPROTO_MPTCP
+#define IPPROTO_MPTCP	262
+#endif
+
 static int  cfg_cork;
 static bool cfg_cork_mixed;
 static int  cfg_cpu		= -1;		/* default: pin to last cpu */
@@ -798,6 +803,24 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 }
 
+static void check_mptcp_support(int family, bool zerocopy)
+{
+	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
+	int val = 1;
+
+	if (fd == -1)
+		exit(1);
+	if (zerocopy) {
+		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
+			       &val, sizeof(val))) {
+			close(fd);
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
@@ -820,6 +843,10 @@ int main(int argc, char **argv)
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
index 28178a38a4e7..9afbc283e8b7 100755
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
 
@@ -94,6 +102,17 @@ trap cleanup EXIT
 ip netns add "${NS1}"
 ip netns add "${NS2}"
 
+if [[ "${TXMODE}" == "mptcp" ]]; then
+	if ! ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 check; then
+		echo "SKIP: MPTCP IPv${IP} tests (MPTCP not supported)"
+		exit 4
+	fi
+	if ! ip netns exec "${NS1}" "${BIN}" "-${IP}" -t 1 -z check; then
+		echo "SKIP: MPTCP IPv${IP} tests (SO_ZEROCOPY not supported)"
+		exit 4
+	fi
+fi
+
 # Configure system settings
 ip netns exec "${NS1}" sysctl -w -q "${path_sysctl_mem}=1000000"
 ip netns exec "${NS2}" sysctl -w -q "${path_sysctl_mem}=1000000"
@@ -143,8 +162,8 @@ do_test() {
 		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
 	wait
 
-	# next test is unconnected tx to dummy0, cannot exercise with tcp
-	[[ "${TXMODE}" == "tcp" ]] && return
+	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
+	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return
 
 	# tx-only test: send out dummy0
 	# packets leaving the host are not copied,
@@ -158,4 +177,12 @@ do_test() {
 do_test "${EXTRA_ARGS}"
 do_test "-z ${EXTRA_ARGS}"
 
+if [[ "${TXMODE}" == "mptcp" ]]; then
+	if ip netns exec "${NS1}" ethtool -K "${DEV}" sg off 2>/dev/null &&
+	   ip netns exec "${NS2}" ethtool -K "${DEV}" sg off 2>/dev/null; then
+		echo -e "\nipv${IP} ${TXMODE} sg off\n"
+		do_test "-z ${EXTRA_ARGS}"
+	fi
+fi
+
 [[ "$ret" == "0" ]] && echo "OK"
-- 
2.55.0

