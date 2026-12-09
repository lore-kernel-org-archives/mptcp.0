Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799445;
	b=zqn6ExcA5O4yXb+1uzmGcyTaFOZlvLpfqG2Bvfb5KHlotrST3vdsgRYcfQBkw35d4Jrs
	 fAz31M3+YzjRMJeriFg14KjsZB6DcDiXKtkwT3Yfqxctgbmzpts8YadLEAhR+izLuJGLR
	 3mAL0X6k9TyJSghOkFVYofYv2Hs4FnxTdDIttFhEnFGXm7Mw+8+b2MLbvFotRURh9R84w
	 Zrzm9e9nU4oz7Fs/0UyNWDCL7rGr52tGSDPaTfVb505WWhfOx1Ohfi5TNcbI8RMu8k7VE
	 JQuh8yRP8SxGqnZNMLi7T6uLoQzc0Cqw5IiyZdlygZAnUYM0uUUR4kxhE83F/srkZQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799445;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=biwybvy6aVZvMbV8GTBanXMwDbxcGuOw6lM5N/CpRVo=;
	b=N76kVKj/CxR4hxmCVj9MfbVidAnlxnsAYP8+qIGAP2wHzEJFP10aA7rmuCGWcnykybMu
	 umegljuvA0ku2ZPBVGbR2C1PWmddhqrsuJR/317nI9tfi7m3YDPrzMMtVKZTr0VG24+Vl
	 x2h5giapHtEY7mPwYjQHUH4addzPrQYgVpOlvBEni3XXBv1fohIPRulKfUbYQRdrLtlV/
	 mtmaaUp+OUNMieCUvE4ezgLiTfl/vTp5hIytMdJs3LkWvfsnbQGocHCIz3aaspeONiSCM
	 entJ/WlVO4WL8E3MPTWezrWN8W/yxvu0hUA4K5BoKNn2IAuUWiCxlp0iBXp2RJC9IJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHBKr2xo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 989E6606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hHBKr2xo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B45F31F00A10
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799445;
	bh=biwybvy6aVZvMbV8GTBanXMwDbxcGuOw6lM5N/CpRVo=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=hHBKr2xoAnA4tTbCJ3qGB62W0aiJ2L2ZAPIcCPbHdEKA0TvPw23iQhKZuvPkdPHrs
	 es6bpEhCHRWsj3rW1CxKlRigjGr6Bi2b6qPcQFVW4bTNd6a7sfAJBNenIZVWkKCR/S
	 QOesQN5X6qLumbhIcDmKZXyzvQB72nxG5SXKF1Pt1OQ2oWN7smUms3M6bmbTuDdUM0
	 iShERO/jDXNiPKKxO8IiSWoGJZRHyRrXn4EBp7SgIcx96yikZp3JT2VBm8Se06UTCX
	 Ov0MsgeQ4L0cz+vAL7rFG+BHH2fm3hgsdVJ7Bwz3VCpo4apOqDOPHt5r1jOdrBPL8X
	 m0Bxp2w43+Mpg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 08/10] selftests: mptcp: cover msg_zerocopy test
Date: Wed,  9 Dec 2026 14:57:06 +0800
Message-ID: <7581b08e8544322a8954a2e1b9bd619b84bb80c9.1796798997.git.tanggeliang@kylinos.cn>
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

Add a wrapper to run the msg_zerocopy test in the MPTCP selftest
suite. It only runs the MPTCP modes of ../msg_zerocopy.sh for IPv4
and IPv6, so the TCP and UDP cases are not run twice.

The wrapper checks MPTCP zerocopy support before running the test.
If the mptcp_sendmsg_zerocopy_iter symbol is missing, it exits with
KSFT_SKIP. If MPTCP sockets work but SO_ZEROCOPY is rejected, this
is a regression: it fails when SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES
is set, otherwise it skips. A test failure exits with KSFT_FAIL,
and KSFT_SKIP is only reported when no test ran.

Update the Makefile to build msg_zerocopy from ../msg_zerocopy.c and
install ../msg_zerocopy.sh via TEST_INCLUDES. Add CONFIG_DUMMY=y,
needed by the net script to create the dummy device, and add the
binary to .gitignore.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/.gitignore  |  1 +
 tools/testing/selftests/net/mptcp/Makefile    |  7 ++-
 tools/testing/selftests/net/mptcp/config      |  1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       | 44 +++++++++++++++++++
 4 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100755 tools/testing/selftests/net/mptcp/msg_zerocopy.sh

diff --git a/tools/testing/selftests/net/mptcp/.gitignore b/tools/testing/selftests/net/mptcp/.gitignore
index 833279fb34e2..1f318a297f70 100644
--- a/tools/testing/selftests/net/mptcp/.gitignore
+++ b/tools/testing/selftests/net/mptcp/.gitignore
@@ -3,5 +3,6 @@ mptcp_connect
 mptcp_diag
 mptcp_inq
 mptcp_sockopt
+msg_zerocopy
 pm_nl_ctl
 *.pcap
diff --git a/tools/testing/selftests/net/mptcp/Makefile b/tools/testing/selftests/net/mptcp/Makefile
index 22ba0da2adb8..c23e36482194 100644
--- a/tools/testing/selftests/net/mptcp/Makefile
+++ b/tools/testing/selftests/net/mptcp/Makefile
@@ -14,6 +14,7 @@ TEST_PROGS := \
 	mptcp_connect_splice.sh \
 	mptcp_join.sh \
 	mptcp_sockopt.sh \
+	msg_zerocopy.sh \
 	pm_netlink.sh \
 	simult_flows.sh \
 	userspace_pm.sh \
@@ -24,6 +25,7 @@ TEST_GEN_FILES := \
 	mptcp_diag \
 	mptcp_inq \
 	mptcp_sockopt \
+	msg_zerocopy \
 	pm_nl_ctl \
 # end of TEST_GEN_FILES
 
@@ -32,8 +34,11 @@ TEST_FILES := \
 	settings \
 # end of TEST_FILES
 
-TEST_INCLUDES := ../lib.sh $(wildcard ../lib/sh/*.sh)
+TEST_INCLUDES := ../lib.sh ../msg_zerocopy.sh $(wildcard ../lib/sh/*.sh)
 
 EXTRA_CLEAN := *.pcap
 
 include ../../lib.mk
+
+$(OUTPUT)/msg_zerocopy: ../msg_zerocopy.c
+	$(LINK.c) $^ $(LDLIBS) -o $@
diff --git a/tools/testing/selftests/net/mptcp/config b/tools/testing/selftests/net/mptcp/config
index 6a96cfbbc461..b44358c178af 100644
--- a/tools/testing/selftests/net/mptcp/config
+++ b/tools/testing/selftests/net/mptcp/config
@@ -1,3 +1,4 @@
+CONFIG_DUMMY=y
 CONFIG_INET_DIAG=m
 CONFIG_INET_MPTCP_DIAG=m
 CONFIG_IP_ADVANCED_ROUTER=y
diff --git a/tools/testing/selftests/net/mptcp/msg_zerocopy.sh b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
new file mode 100755
index 000000000000..26784dcdfd4d
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
@@ -0,0 +1,44 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(dirname "${0}")/mptcp_lib.sh"
+
+mptcp_lib_check_mptcp
+
+if ! mptcp_lib_kallsyms_has "mptcp_sendmsg_zerocopy_iter$"; then
+	mptcp_lib_pr_skip "MPTCP MSG_ZEROCOPY support is not available"
+	exit ${KSFT_SKIP}
+fi
+
+if "$(dirname "${0}")/msg_zerocopy" -4 -t 1 check &&
+   ! "$(dirname "${0}")/msg_zerocopy" -4 -t 1 -z check; then
+	mptcp_lib_fail_if_expected_feature "SO_ZEROCOPY on MPTCP sockets"
+	mptcp_lib_pr_skip "SO_ZEROCOPY on MPTCP is not available"
+	exit ${KSFT_SKIP}
+fi
+
+passed=0
+failed=0
+
+for fam in 4 6; do
+	rc=0
+	"$(dirname "${0}")/../msg_zerocopy.sh" "${fam}" mptcp -t 1 || rc=$?
+	case "${rc}" in
+	0)
+		passed=1
+		;;
+	4)
+		;;
+	*)
+		failed=1
+		;;
+	esac
+done
+
+if [[ "${failed}" == "1" ]]; then
+	exit ${KSFT_FAIL}
+fi
+if [[ "${passed}" == "0" ]]; then
+	exit ${KSFT_SKIP}
+fi
+exit ${KSFT_PASS}
-- 
2.55.0

