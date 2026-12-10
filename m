Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885199;
	b=uuCsRGnAsFm/C0C0uQ7begW/MAiR8sMwryribn4jJpP15fbRLoef7VRJL28AGa6V85Se
	 FAfqj2mcx6rh5lN54v+3OTLgNcq1uSB+y8sDrunWVMnH5sz3Co4dm0uHW3ZmwxbgNNqF6
	 ll0WrVKjCLJzhs4Gcz18l0ixYCHZSL4WQMbI3X3U3u0DPLigUT/fQ7b9gcw2G26HlGgjs
	 HsS5lfFM5wT9EiT7XWL7varVBzE6HkSK1OBhALzqt6wbs3Dg7PiBKeu0dITjfa4NxV1Mq
	 YfbWEqgY36tN5IqAhqsUdZVQKlcPa5fhDjIWxmewLA5RaYs+vb0pO/Sf+XipnON2pYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885199;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hzmj7rFMQF7ooe1cAi/4Eb0hPNx4IeUi1J76c4y5PZA=;
	b=piyBCH9rDbF82uNlEhcDxxDzPFElEcQkTwsEujH3k56NUankxJPONDEaeG4yYULpzJNO
	 Oiukpe5io5y6pYoG8uUdq8Qn9nwY1RbWSfLYqdZyqNERZvZGb0TgZzPUS1g1716Wwatr6
	 6rYyxM9TK6meNNe92BMWUeam7Ac4PLe1w2JTE6bDGfYNdQL53zTjCPiXUFQcvLywrtWnO
	 9/Jk2sXvAqmwYlCv4zKX9Wne0AVOJCTOLoHMacdBsl2AGjnW2W/vA/DsmL7eUPQ0pKmhQ
	 dixOjJIodbq9qBc+C5SOkpvLdcg6oWpitNeQJA8q5A51Vr+zgpOgcOJgN1Uc56fwFyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpOl0Ltl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A55606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fpOl0Ltl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A4CAA1F0092B
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885198;
	bh=Hzmj7rFMQF7ooe1cAi/4Eb0hPNx4IeUi1J76c4y5PZA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=fpOl0LtlxTh4mTu+Bm7qK3p5pd0MppIByeaIsgl99oVispK1Ti1lGaXZ27Y8S9ngY
	 kgwy+l2wStZgpLkNkgmgm+RkYgPMajqnboTGO+bpemKYHwTiDgzXzUqITJUrztkidx
	 tQ+oZemJ6IuF8N0mkGU+Jg/xaY2K8BH7faTLfvLB2CXiHMQZG71Ad9TbKa3Lu99j5P
	 sOMIKeZc7tNvuNJK11cr813wu68ClBAOGybwtsydPTFRGpipCQ8EH3V7oySoGVywOL
	 4d2TgSeUFcJ3TIncHzi+KgwqPMZORc5NFwtdXcj16JSNwusr8gVI1OmbX+mfRIzMmS
	 nMifxYe4vfyHA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 06/12] selftests: net: msg_zerocopy: add MPTCP support
Date: Thu, 10 Dec 2026 14:46:20 +0800
Message-ID: <fe5bf0f58ccdb59ec5fa3b87ea4393b67cf9d73b.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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

