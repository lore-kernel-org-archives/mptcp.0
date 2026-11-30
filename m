Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796019976;
	b=e+bMuA0Ch0bSxlzMOx8P0Uq/JPQpGJPrG1qTAbWypNO6NnGakHZzCFrQUTlFhoUy+Hhr
	 V3b0CSWMKtO3rc1xxSExRq2CSJfbV4Mus5NF1gdToipvP/IqKcqzoOYeWv9FFEwqJSq6f
	 OTcfUDXh0rfSv4TH7YSC7f/F5eOj7/WbSImYlwep7w2Z6shxvAogauON3Zcyevcb7tDjF
	 P2L9GA82GwpueimSyc+oYQz0xSjvSo9Dq7EldPt6ZcT+lp5e/QFpkRjB4jhy3+zUtXKDG
	 /CAv4Xk4MsDE0MyKV3Hew0TF0A6dZaCO9OUnlbfbcqciCguLFFaA/OP2+Jzolbk+tpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796019976;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=41W5fCDI7Bc2sP9p62UnSpcFmlFpaxiE3FotKy+PS1c=;
	b=5m7BD72UWOU+1D6QztbNcDIzIII8ip4SkAVWFv8iX3qsHS5qgMEzFQTa01pKy2dAdaXc
	 +H8ZWIlyiMUW4vjjtXGpI9qI0H1eNoNAEO0arYQVftl7KbkGGuAkX0SwrmfbJZSoFLPc8
	 R2MD7CAOjQbapWGgJ4XqIffgT7f4pjLZKvio6JLCsIMNv5ZbrWeK/XpmFPe9w+q/ZPHWO
	 U+PjJ64ffZ4x9HU7c/pwevU44DloNiqJQFiBgwqmXu3/bkgiJDm/uVpSLWL2prWSIDuP0
	 9CYOHNxtZqiD64MocUF6zo3iOOIvjXuzhofsBLKA1RddKoOPVxbPJBzQBupYjwsDSuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1GEowfz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0029E606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 06:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b1GEowfz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 596071F008A0;
	Mon, 30 Nov 2026 06:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796019975;
	bh=41W5fCDI7Bc2sP9p62UnSpcFmlFpaxiE3FotKy+PS1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b1GEowfzSnHXdwa94B2qgcFl2fcw9EwGuabsjNQI95M6JxYRAKpZimFHPPsgjrIsS
	 3k355fzkMmiG/FRlVDfFLh+0gmthkdGfPl1Lf3yGqhMitjUXPNm+/OqB6E7K1NysZO
	 +ZnteyTjLHPzqfqOdR9uJPlPHJUDTeyHwMPIqy6mw/rh5IKHOc/K/U1pdmmp0uy8rG
	 IVR1pzL1BCWI3+UnuUiSGX4iawN7MN7f/QeyGbq8DPhHXmTQKoC/oHk8PcjzcoInis
	 XOViyPfBRKRzoebiusyaTy0yJK+z4gJdtG9lH26Wg2ybV6bc/YnIjMLDejzR/rgKLU
	 jUaNeIiXopzcQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Cc: Geliang Tang <tanggeliang@kylinos.cn>
Subject: [PATCH mptcp-next v12 7/7] selftests: mptcp: cover msg_zerocopy test
Date: Mon, 30 Nov 2026 14:25:54 +0800
Message-ID: <7e7e09aa0c307412e516ac35cadbe403c99d7a95.1796019473.git.tanggeliang@kylinos.cn>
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

Add the msg_zerocopy test to the MPTCP selftest suite by creating a
wrapper script that checks for MPTCP zerocopy support before executing
the existing msg_zerocopy.sh script in the net selftests directory.

Update the Makefile to add msg_zerocopy.sh to TEST_PROGS, add
msg_zerocopy binary to TEST_GEN_FILES, add build rule to compile
msg_zerocopy from ../msg_zerocopy.c, and add ../msg_zerocopy.sh to
TEST_INCLUDES for out-of-tree builds. Also add msg_zerocopy binary
to .gitignore and CONFIG_DUMMY=y to the config file.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 tools/testing/selftests/net/mptcp/.gitignore      | 1 +
 tools/testing/selftests/net/mptcp/Makefile        | 7 ++++++-
 tools/testing/selftests/net/mptcp/config          | 1 +
 tools/testing/selftests/net/mptcp/msg_zerocopy.sh | 8 ++++++++
 4 files changed, 16 insertions(+), 1 deletion(-)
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
index 000000000000..118fff27dc5c
--- /dev/null
+++ b/tools/testing/selftests/net/mptcp/msg_zerocopy.sh
@@ -0,0 +1,8 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+. "$(dirname "${0}")/mptcp_lib.sh"
+
+mptcp_lib_check_mptcp
+
+exec "$(dirname "${0}")/../msg_zerocopy.sh" "$@"
-- 
2.55.0

