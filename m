Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808883;
	b=EhnyXHVXTyM4GTuH8NPQuozHmqf2Ps3290hJgfsnUHoBmrCF7W3JfXfPqLHadZUmYCr9
	 YtNrOB3dr+5uuTqdEQUx6ixOyQWCDsQ5Bq33dHOQ32vJKIxMK2Lh4mzw95Tm2ThIzVEoe
	 P8DzPi2cv0tMntxfjbWg6GtPda+SlIpCvv+sddQDOnTzrhPNbwecJBfwhLsbyZiVccxqs
	 Lyy31f2GVjvHtCBrAXsFUQB9Wzy6MQNvU1cByufSn9kDKVAgqcrvUgy+N4iX0R8fAlU91
	 jbuQhjb6mFYOWwa7+1RHgtoqCBlJxrcHaAEps/Qiu/HZAUJdh7juvjfJ/UjkSixf4VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808883;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HPTdbzh+Nk3SHOJCjV64a4joSXEehUzNvWHUHjD6dTs=;
	b=IATzGQUfZQEZecUMM4yv9fK7YEy808gChTaTRc36oMQ6lujzl9z8Xh1z4FHlwzLw4aUc
	 OJyrQXvJY2SwnIu6PAZR4wbdKKAACS8JY6qRRSoQep1r1tK1ZpPNu4RWNSVBG4PuR/9wj
	 6i3m91+eoNQXluTxzQP/NMqrrDOz/ksDiA7pRddOj8U/HUmTAcv4ogxAGUpw0b/ZEc1Y9
	 2KBqtlFIwVg2utRpFjeOpeHM3teACG+/XPrU0MAtZw6hkm/uZGI5XN2Y/h/mfIFUlLkri
	 LXWqECgRC72s70zm5A61wrV68/fq0ZdYMozDgQnyMmuJ/5M0gsd/xyTpUSSma8q9bhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw8QlDXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3CB9606A330
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gw8QlDXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5FB21F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808883;
	bh=HPTdbzh+Nk3SHOJCjV64a4joSXEehUzNvWHUHjD6dTs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=gw8QlDXeOkULPTvquwHmADDflpC07e1ZDtLItiSlsmFsP9zmfUYYw6MayqH7yTKmL
	 AiNC29wPBs6F7ykffUNh58b7frzryuFbRrgf2OXau7IAY8jUKsvpzs0FyuOwVw7jxC
	 SSlNUAKmQXMh+dIPaEaqLWIELwwoptxcIu8xwWN7GKrorvEWeiwMPOMQEZvTM47woQ
	 xOc62PjnROVNjEbdysbo1oPSF8fqV9AQhCwhX/bpXIOHPRg50keIjNAFcQSZMdMpDw
	 6AQm6AD6H4DeQUrVq/ol6acLZd37h9W2PO49jefqcIcuWKAp10Fk3qlmyvXoW2RhUC
	 jhmklgJqjIKFQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 08/11] selftests: net: msg_zerocopy: add MPTCP support
Date: Wed,  9 Dec 2026 17:34:24 +0800
Message-ID: <da86b920ffe6107b07f5970022d749982fc28982.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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
 tools/testing/selftests/net/msg_zerocopy.c  | 33 ++++++++++++++
 tools/testing/selftests/net/msg_zerocopy.sh | 48 +++++++++++++++++++--
 2 files changed, 78 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/msg_zerocopy.c b/tools/testing/selftests/net/msg_zerocopy.c
index 1d5d3c4e7e87..5218e4a81c52 100644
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
@@ -798,6 +803,30 @@ static void parse_opts(int argc, char **argv)
 		usage(argv[0]);
 }
 
+static void check_mptcp_support(int family, bool zerocopy)
+{
+	int fd = socket(family, SOCK_STREAM, IPPROTO_MPTCP);
+	int val = 1;
+
+	if (fd == -1) {
+		if (errno == EPROTONOSUPPORT || errno == EAFNOSUPPORT ||
+		    errno == ENOPROTOOPT)
+			exit(4);
+		exit(1);
+	}
+	if (zerocopy) {
+		if (setsockopt(fd, SOL_SOCKET, SO_ZEROCOPY,
+			       &val, sizeof(val))) {
+			close(fd);
+			if (errno == EOPNOTSUPP || errno == ENOPROTOOPT)
+				exit(4);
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
@@ -820,6 +849,10 @@ int main(int argc, char **argv)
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

