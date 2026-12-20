Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725764;
	b=ocEsRb4BvuBSHx9gRwNL61dIY9E3TlEtCCsbM12GycwzhBPhSfQckXS/v+hA+rrAI+L/
	 eSJSd6UdBzgFKsAfQhmRRquzlmN/b8pawfhsOehoCyxcO+kzHqYvye3qYb/6jPlbgGh8H
	 vsYiPVV11ZoE4R1v57lJomhgv6eUOH0ET781gfXZ9ZCB/kfsmOYwy0ZUpsIlCu3eO4Dr6
	 8wYUZKse+41IDfh4ezZYWmjEcJ69wcTF4+Bfw3GJht1FxNqhgjRe8LoP5SZNBEnFZoIOS
	 J1dvMSdnGCSAuL5NE8yOYVLPeVG9tmZpEMBVuLD5omoUObNnNw+wZnwFcrdi14xgmTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725764;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5ol3Wv+mA+K+z04xxS8n7QuUJTHR7Dhx4/14gEWUq6A=;
	b=Ceiif25PoNeNXTIcwFjif1/9pON9FYmcXpKY/YMh71ipLakA9S23vyDCirJgBwL4K5e4
	 wtD1gv9KpuhivqWFIMqtkcC8Vds7Fo6tnCFCJqCnLIeDLnam3DpkojIAOBcBRuKWKYkKZ
	 3r3YWVidXdZ9bE3YApWquKcKQswsU7fd5PqDlKJySlhv9HngoGDux45JnqIY/nOm8/Y+9
	 jImOZ5+GXJkWbQ8qrfGckYGvrU0rFev1Q3ZqtxfDXqW3hT1cufVKwMvw4EeNc37Kjh+4G
	 Ftgv5VOdMHMVRs/BhqoYZ82GHzl4CaJg6LLKwgxyNieCczeM3iEy/pAXGBuQX6qBbDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFpxUTAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8921B606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QFpxUTAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0CB71F000DE
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725764;
	bh=5ol3Wv+mA+K+z04xxS8n7QuUJTHR7Dhx4/14gEWUq6A=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=QFpxUTAGGAH8TUzitdX4HlbYWt+3ZVrMq/8njg6n6av8ijbB6/PKYrZ2eH8p3qbei
	 ValfakXgnTaxOwsiRNbU3KhwlqMM1fYf//iGg8G50y7Ljk6htu4kZCjCuw/A9XaeAY
	 XIJe4e5dLYkPMsBdiJ2z0cDCgjG0cetfOnRBbDdZDL7wKybqhiCz93hGd1MChvQR6m
	 UEBH8VVm2y6goD9gEEhM5J2g4fT2sNyhYVaBmux6/y7qMrI+0MOn3eySQy8mBijwcq
	 CkeCOjJkZF8gSKd4fWF0JEIntWXi2AmyZq/EnCrKhzFbJQ2zdmLunqYQKj5Xm9Ig3f
	 rwLGvNFMz3NCg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 6/6] selftests: mptcp: cover msg_zerocopy test
Date: Sun, 20 Dec 2026 08:15:28 +0800
Message-ID: <718c01f21c9254dea9a03e54dcd6936b1147cf83.1797725557.git.geliang@kernel.org>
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

Add a wrapper to run the msg_zerocopy test in the MPTCP selftest
suite. For each of IPv4 and IPv6 it runs the TCP mode first as a
baseline, then the MPTCP mode of ../msg_zerocopy.sh.

The wrapper checks MPTCP and the ip tool, and changes to its own
directory so the net script finds the locally built msg_zerocopy
binary. Each run is recorded with mptcp_lib_result_code and reported
as TAP output.

The net script exits with KSFT_SKIP only when MPTCP or SO_ZEROCOPY
is missing. The wrapper turns such a skip into a failure when
SELFTESTS_MPTCP_LIB_EXPECT_ALL_FEATURES is set, so a regression can
not pass silently. The final result is KSFT_FAIL if any run failed,
KSFT_PASS if any run passed, and KSFT_SKIP otherwise.

Update the Makefile to build msg_zerocopy from ../msg_zerocopy.c and
install ../msg_zerocopy.sh via TEST_INCLUDES. Add CONFIG_DUMMY=y,
needed by the net script to create the dummy device, and add the
binary to .gitignore.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/.gitignore  |  1 +
 tools/testing/selftests/net/mptcp/Makefile    |  7 +++-
 tools/testing/selftests/net/mptcp/config      |  1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       | 35 +++++++++++++++++++
 4 files changed, 43 insertions(+), 1 deletion(-)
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
index 000000000000..6ed81993c00b
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
@@ -0,0 +1,35 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(dirname "${0}")/mptcp_lib.sh"
+
+mptcp_lib_check_mptcp
+mptcp_lib_check_tools ip
+
+cd "$(dirname "${0}")" || exit ${KSFT_FAIL}
+
+ret=${KSFT_SKIP}
+
+for fam in 4 6; do
+	for proto in tcp mptcp; do
+		rc=0
+		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
+		case "${rc}" in
+		"${KSFT_PASS}")
+			mptcp_lib_result_code "${KSFT_PASS}" "msg_zerocopy ${proto} IPv${fam}"
+			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
+			;;
+		"${KSFT_SKIP}")
+			mptcp_lib_fail_if_expected_feature "MPTCP MSG_ZEROCOPY IPv${fam}"
+			mptcp_lib_result_code "${KSFT_SKIP}" "msg_zerocopy ${proto} IPv${fam}"
+			;;
+		*)
+			mptcp_lib_result_code "${KSFT_FAIL}" "msg_zerocopy ${proto} IPv${fam}"
+			ret=${KSFT_FAIL}
+			;;
+		esac
+	done
+done
+
+mptcp_lib_result_print_all_tap
+exit ${ret}
-- 
2.55.0

