Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872882;
	b=cFVVk5dULshSmcvM7DD1qHFt/hx1vV2c3VOtatR9iXXL2wojyLFGGe7H8I7FONB1qXJI
	 pqPnvSfefCzy9mJK6HoEM1GO4N12t3ihxED8ZdEUqSeLvbqQZYRvr8oTj7oFo5Ir4DSD9
	 gi/MhRtF2fcafhEaZMQc2zZm8VuDIvQUZIezvQrt8hKwURLDFa4e4faVN1KwTgVP7/MWG
	 kqrsRpDMzbgv9xZhZ+fe9ZNM5L+sJZ5Z2DWxp/P0HSMwFOpPDbFZlyO3pnI0HVyceW/Sp
	 A2+k149xJSLJhVWA9acQ+cP4lsVOH+O84ZfPGOK3mw3i9Eqd737aeeEJjThGc8aTD5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872882;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5ol3Wv+mA+K+z04xxS8n7QuUJTHR7Dhx4/14gEWUq6A=;
	b=B5vxvhjWaaKPI1D8yESswZT12OFJY1Rt/Gn3DGVas8D4tFeDvCE/TI1dDiOq7Wgn3GG6
	 hx2eyN4j9jx5nBk4g/4IRhSJZKp10UlOE94qntvtiwaenkEefhFfVJn95IT3GoJ1XgKSy
	 +7RI+ERlBON/DR+mywMEgB4oVJKBAMdealVCqw1sNUPIYzoVBFTBWPyaFexp7+P/NSpqc
	 UnIJs5drfHa4pV60IGYESd/lqjicNYCIAMUsufLYOoKns3jgXAN6CfeopR2vkKsxbBcVV
	 LSAZ0kJAg5QZs/DJ/q/nC0bVPAxAz2MGAVtC9GfMW0NpUd//bBKY+U9Crj/dmwcyjHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="eWCrX1/8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD559606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWCrX1/8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 297311F00A07
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872882;
	bh=5ol3Wv+mA+K+z04xxS8n7QuUJTHR7Dhx4/14gEWUq6A=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=eWCrX1/83Bmvi3U8KNLdctiIrf5q2pWGRzovq2W+n2v7ZN3N2eEwYAI7mcRwICF91
	 P8n1TARnK0On/6HnONZhilFtfVm6S1ESJdL2TEIUrPEHyk0w+QMxGu1tLHj2qM8L0H
	 u08wAbf+1X5n8YoNUjsaKsKR8Ippe971Qo8V735/lMKH9T/QePavqdMzs0MdBWwJdO
	 QKT2x1vM3X4yi8Ur6LnM8tAvAlT32BzqHtYGLxXFX7xtpY/4tU38sLpPFxb+VUbEA/
	 ag9LMghUr38okgW6NumMV7VOmPCYYymtncbPvFY3I/qTc6/Lr0239Ihrjc6pZp0YA8
	 EdyyYBLMbTO3w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 09/14] selftests: mptcp: cover msg_zerocopy test
Date: Thu, 10 Dec 2026 11:21:02 +0800
Message-ID: <101fcd58ce86740ddb4ffc8ffb3573d20b55f045.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

