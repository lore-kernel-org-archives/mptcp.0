Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019974;
	b=bnJqFWLp7tIuP9YB8uLt3p/6v8ls+LAN8LoLsKxF1qlmV82ai2Muc8t63ay1G8CMoxNw
	 wqwzLRqgYUtce82O0JkFwYwMeqqYxdAfiW8BdABH8MptWTT1PR2hCCaTrytvGx8PHJB5O
	 QaCsGme/7xJZuZMXbNXjLVHFYJAr8d/b9x0AQFLGYXgjFIBLMGMWxl1dKusommEdwXhPt
	 48gJdghCVF2883ifz/Q1dpfwo7IS1YG/fwVHsW1p7KQYZv73clG62FAAcA1JYByx7RkRO
	 wYFeG++GpqdhqJoN+7CX45z4Y/rIiI2R6vKjIEa3PqmhZp2v2ANhOOpJe4E+Ep9JnNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ET3gl9FWB6DHcLiwLuPaAYkR+e29102bPbpU5dssdeE=;
	b=FdK4mPLTzyocjsj71YO1hFpoRh7jGRqzq14R4isgi9GAqjPXR3PpY9yaG0qOHZo9kYN2
	 t2SnGiJnq19MQY8EoK7NBXP8DQCCEK3yGfA4GIRzqrMtTxQXWAau96nFp7IonTsqHnNiq
	 fXYFcEfd2v32Mn1fQTWb0YScww4ax2yItu4yfAAAkhPgOBlhkCaj5Itx9BRn1DCLEIFuU
	 AxzJO8O24Ady/cyNrt6d9HGohvBL6XR9Ffz9PfKPczw1dfPnrVvbJP0+L+jAN+SODkhRo
	 SB6Q8omaX0gprHW02fXKwVhk8aoF/U3ChH9js56UV4O9a8hYFov/CyxKcekHXBxJLWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFHgnlGj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3288606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFHgnlGj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DCB61F0089B;
	Mon, 30 Nov 2026 06:26:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019973;
	bh=ET3gl9FWB6DHcLiwLuPaAYkR+e29102bPbpU5dssdeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFHgnlGjnO34PVLM0PeREO17fHWNT61ac9I0RAPALfg7oGKXEVEcIWn4rLDK6sc1C
	 DMf9ffXTAx645uUIuXLlkdWQB4Ot04LFkRbet+c4hxuuhFwCPrXrFeuLS7IAJRavU1
	 K/S8ORWAYNWo7fucC6/HI2/xl5NiBfu4mWoRCq6aS5d1UfQ3ok1taOluhqT7bisK2U
	 2l9IKsl0LrbdBwB1YswfuXFlpbkLJdyj+Fuwb0zm5DLjRfONWEbxTKDovcILtdnUls
	 sGiezUkKkQ1SqjP+YyksN+J4ENwhfJ89jtsbbk8PF1UEvMj9uw3YsziJqao85d3WLL
	 arWm/TVQdVN2g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>
Subject: [PATCH mptcp-next v12 6/7] selftests: net: msg_zerocopy: add MPTCP support
Date: Mon, 30 Nov 2026 14:25:53 +0800
Message-ID: <cfec87fb7c8aae18dbc27fe952bca9d988722cb7.1796019473.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796019473.git.tanggeliang@kylinos.cn>
References: <cover.1796019473.git.tanggeliang@kylinos.cn>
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

Add support for testing MSG_ZEROCOPY over MPTCP sockets. This enables
the existing msg_zerocopy test to exercise the zerocopy send path on
MPTCP connections by specifying "mptcp" as the test mode. A new
"check" mode is also added to verify that MPTCP and its zerocopy
support are available before running the tests.

A fallback definition for IPPROTO_MPTCP (262) is provided for systems
with older headers that do not include it.

Usage example:
    ./msg_zerocopy -4 -t 1 -D 127.0.0.1 mptcp
    ./msg_zerocopy -4 -t 1 -D 127.0.0.1 -z mptcp

msg_zerocopy.sh is updated to run IPv4 and IPv6 MPTCP tests in the
default test suite, skipping them if MPTCP is not supported.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/msg_zerocopy.c  | 27 +++++++++++++++++++++
 tools/testing/selftests/net/msg_zerocopy.sh | 18 +++++++++++---
 2 files changed, 42 insertions(+), 3 deletions(-)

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
index 28178a38a4e7..1dd471e3781b 100755
--- a/tools/testing/selftests/net/msg_zerocopy.sh
+++ b/tools/testing/selftests/net/msg_zerocopy.sh
@@ -32,13 +32,25 @@ if [[ "$#" -eq "0" ]]; then
 	$0 4 udp -t 1 || ret=1
 	$0 6 udp -t 1 || ret=1
 
+	if ${BIN} -4 -t 1 check && ${BIN} -4 -t 1 -z check; then
+		$0 4 mptcp -t 1 || ret=1
+	else
+		echo "SKIP: MPTCP IPv4 tests (not supported)"
+	fi
+
+	if ${BIN} -6 -t 1 check && ${BIN} -6 -t 1 -z check; then
+		$0 6 mptcp -t 1 || ret=1
+	else
+		echo "SKIP: MPTCP IPv6 tests (not supported)"
+	fi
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
 
@@ -143,8 +155,8 @@ do_test() {
 		-S "${SADDR}" -D "${DADDR}" ${ARGS} "${TXMODE}" -Z 0 || ret=1
 	wait
 
-	# next test is unconnected tx to dummy0, cannot exercise with tcp
-	[[ "${TXMODE}" == "tcp" ]] && return
+	# next test is unconnected tx to dummy0, cannot exercise with tcp/mptcp
+	[[ "${TXMODE}" == "tcp" || "${TXMODE}" == "mptcp" ]] && return
 
 	# tx-only test: send out dummy0
 	# packets leaving the host are not copied,
-- 
2.55.0

