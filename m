Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797818959;
	b=j2Lx1SrWIxvg8hEIi3GR44S8AbuJW4M++0RvyHtwQmp23vpCfgGgeYsdZ/zCP0G3vBtO
	 2CoAN54Gir1hegfaX9tpC7xiliQmHp7REgwaawegZkhsStftRj4M8FCw9THB0w6MWONAe
	 UqyJjOsi05Z7tusghytPaqqW3/jIy7vTj3lT3L8Wk81U8AwXtEyFHzhU+37qcGkK1xGhB
	 9u4eDuSmWmJ8++vYv1VnSuCmwsfAL7asICnmAOqhpPGcbGSqVbgla5IkpMER4RIdkNx0g
	 LUAS3e7H5AKCuWdUVohFqctv85TA7ZMNykyU2JVr8hhWPBpxIaFZdAnnIaPHtFYgNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797818959;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D2hduk3IKmU6iP7ugAWjynBHP05pMg7XOSZ+499NNjc=;
	b=srkDAe1AsEQeask9PMOBS4XE0vktT10G8Q3xejBScu5Et78i7hCDy2KwdaWz8yZ71pWs
	 8uwSu+raMQH96AFOU27xe4cNPxLBmRLTYLwaUsGO+WXhJpeZrvku1K+o65w3Zg/2VDmQB
	 sehHjq/xT9TkI7BCxIMKcQ8DR9HOWhvxwMDpnPvVIg+zRAme8HNjW1L6vJttRkpoQDHqA
	 lcl1uU+WDL1aAXu1Lm/IhScZq2Mhwl1MF6CBc0SerUY5dofEfvwssnKA9TNFCVIJNgBQ8
	 Obi55sUkUEWahchY1eT/wAn45YXmI8jBEgZ7IzLr2fxYZ0/Te9ceOMCmxkPJ12+g9ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck22SPcM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F77606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ck22SPcM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41ED11F008B4
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 02:09:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818958;
	bh=D2hduk3IKmU6iP7ugAWjynBHP05pMg7XOSZ+499NNjc=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=ck22SPcM92GaGaj1xNZ/NVP2vr6KMEnD7dF14rNeDUuXFjJ6Q93qgY3b9vsiSTumy
	 XccBfJ0Lcz6MrcGbWBqNbJ4eyXW7RwjYLdCjp8JUw86DityRjuTdP6boaZZXHw1JAA
	 qfJ2/hnA8FGTYzfQfxGFAjCQOLkV+3mHa4lsDwpdoh6LgAskCE2OoUDg+SYERkskCX
	 lqRAiaJvyQcYvp436TQ/sB7Y1L7cdcdZMKVusUklq7X8i3mEu51b7EJpfqPjPOb47a
	 Pq2MGsZD2dfMZ1HCwK88FXc73GAGuFn6K87cLL4DevIcGnU8aMJrTbjCDIGuIpsrP4
	 FDyT96Wf6rs7g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v18 7/7] selftests: mptcp: cover msg_zerocopy test
Date: Mon, 21 Dec 2026 10:09:05 +0800
Message-ID: <39c44b04129318466fb56577dba33f188c1a33bd.1797818330.git.tanggeliang@kylinos.cn>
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

Add a msg_zerocopy.sh wrapper. For IPv4 and IPv6 it runs the TCP
mode first, then the MPTCP mode of ../msg_zerocopy.sh. It checks
MPTCP and the ip tool, and changes to its own directory so the net
script finds the locally built binary.

Each run is recorded with mptcp_lib_result_code and printed as TAP.
mptcp_lib_fail_if_expected_feature turns a skip into a failure when
all features are expected. The final result is FAIL if any run
failed, PASS if any passed, SKIP otherwise.

Build msg_zerocopy from ../msg_zerocopy.c, install ../msg_zerocopy.sh
via TEST_INCLUDES, add CONFIG_DUMMY=y for the dummy device, and
ignore the new binary.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/.gitignore  |  1 +
 tools/testing/selftests/net/mptcp/Makefile    |  8 ++++-
 tools/testing/selftests/net/mptcp/config      |  1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       | 36 +++++++++++++++++++
 4 files changed, 45 insertions(+), 1 deletion(-)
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
index 22ba0da2adb8..d890584e2947 100644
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
 
@@ -32,8 +34,12 @@ TEST_FILES := \
 	settings \
 # end of TEST_FILES
 
-TEST_INCLUDES := ../lib.sh $(wildcard ../lib/sh/*.sh)
+TEST_INCLUDES := ../lib.sh ../msg_zerocopy.sh $(wildcard ../lib/sh/*.sh)
 
 EXTRA_CLEAN := *.pcap
 
 include ../../lib.mk
+
+$(OUTPUT)/msg_zerocopy: ../msg_zerocopy.c $(LOCAL_HDRS)
+	$(call msg,CC,,$@)
+	$(Q)$(LINK.c) $< $(LDLIBS) -o $@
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
index 000000000000..06bc4f6eabcd
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
@@ -0,0 +1,36 @@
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
+		msg="msg_zerocopy ${proto} IPv${fam}"
+		rc=0
+		../msg_zerocopy.sh "${fam}" "${proto}" -t 1 || rc=$?
+		case "${rc}" in
+		"${KSFT_PASS}")
+			mptcp_lib_result_code "${KSFT_PASS}" "${msg}"
+			[[ "${ret}" == "${KSFT_FAIL}" ]] || ret=${KSFT_PASS}
+			;;
+		"${KSFT_SKIP}")
+			mptcp_lib_fail_if_expected_feature "${msg}"
+			mptcp_lib_result_code "${KSFT_SKIP}" "${msg}"
+			;;
+		*)
+			mptcp_lib_result_code "${KSFT_FAIL}" "${msg}"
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

