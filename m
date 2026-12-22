Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932342;
	b=yFhXDKcBPVk3T5aZuqFcM5vzk/AJwRvi3QQcSI/DFTtp+U2TXGBV6FzI8O1zh7ev1vJF
	 +oCjXZCZXGNitbAooY+fqwujxj+cy0LI/aIKcSDyDgTKh5H+kfxI8wbmxtj91Ew4r1YbL
	 i2JN+hysV9CPZU6WNkY+lsdtcbPrWu06OWsGiFDUsHSZ1Z5xF7lRdGrQjdpP+nyD//Mvx
	 8G9oRPsBEamn2KscFHKs+mvIUdwDUSwmE3Xn81xl8grUDxh8MMXl3mh8G0Hmmn3BZ6GB5
	 22Mnv2GFUQho/qc+XXXGRYSsXwwBZpg2Po0Qx4jLwIvwz3vYR7CnNByCaXV2Bqx2y4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932342;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=TaU96aj9VeoJnqsxWdqCJ7Jt3UHiQxyX8skC6KNfmGI=;
	b=x3UBJibyHgnVsMniMKkWOm0tby0l7J9HzNALMbqlbjtjap9xCOTserHsYHbXOJKbvRWS
	 0Yp1ItM8/eG+sHpbfIfwtznZRYlPemSz66HyTYotKErwtqu9bifFLFaZ2uTmx4wIIra76
	 kBerUye1W23hyPVuqXaAOYl/CTuxB7Z9pAi3tqXEyrCi/w+CwDahlFKUuPjkutpb04Kal
	 STiBEswxY6ZmTMZVzcxawHIsBHV3pYTfa4w1+i6RWeHHzeu4YU+mMQDRHpL8oJC9QK288
	 On7sOJMOn3Uxli0GLF+cju/EapcNR95PvfSZOKzv6eRIj/Xajhyody3i3GB9du46eyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYYoFYSI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2285E606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:39:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RYYoFYSI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54C811F000D9
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 09:39:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797932341;
	bh=TaU96aj9VeoJnqsxWdqCJ7Jt3UHiQxyX8skC6KNfmGI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=RYYoFYSIavhb3g19BpKp8eujcfbM1S5FKrSahP1U8KESqqj9pJ2YJm7m87Ensapfd
	 Il4NdKIm4EcJ9/J1Bzr+yJu+6/qPDZzgYSnBELctb9d3/5FgsbsN3O0MsBXCrKTofN
	 3YlWonROU5EyfVvGOoooo3D490AubdDpZ3uaW817eGEcAedBjFmVFlIgrBmPPO348V
	 GCN+4jZjmQnJmq53Fe7bbB4AntAvkOmtdDKnUW2yn0rUWV01Fy7FsVRzduzQZA/oFR
	 xa+6oQ37zQiwMwRDdir7P7yl0g/S/YLYWSjt9f+l3m6E/7p/QQNZLr/F+1+GVQl9M6
	 OGHlSAEGDGPbQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v19 7/7] selftests: mptcp: cover msg_zerocopy test
Date: Tue, 22 Dec 2026 17:38:50 +0800
Message-ID: <0ad181d86d0c3dc6a1e594b918af19fe45847c6a.1797932095.git.geliang@kernel.org>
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

Add a msg_zerocopy.sh wrapper. For IPv4 and IPv6 it runs the TCP
mode first, then the MPTCP mode of ../msg_zerocopy.sh. It checks
MPTCP and the ip tool, and changes to its own directory so the net
script finds the locally built binary.

Each run is recorded with mptcp_lib_result_code and printed as TAP.
mptcp_lib_fail_if_expected_feature turns a skip into a failure when
all features are expected. That mode also exports
MSG_ZEROCOPY_REQUIRE_SG_OFF=1 so the SG off round must run. The
final result is FAIL if any run failed, PASS if any passed, SKIP
otherwise.

Build msg_zerocopy from ../msg_zerocopy.c, install ../msg_zerocopy.sh
via TEST_INCLUDES, add CONFIG_DUMMY=y for the dummy device, and
ignore the new binary.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/.gitignore  |  1 +
 tools/testing/selftests/net/mptcp/Makefile    |  8 +++-
 tools/testing/selftests/net/mptcp/config      |  1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       | 40 +++++++++++++++++++
 4 files changed, 49 insertions(+), 1 deletion(-)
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
index 000000000000..3ba661420496
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
@@ -0,0 +1,40 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(dirname "${0}")/mptcp_lib.sh"
+
+mptcp_lib_check_mptcp
+mptcp_lib_check_tools ip
+
+if mptcp_lib_expect_all_features; then
+	export MSG_ZEROCOPY_REQUIRE_SG_OFF=1
+fi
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

