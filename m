Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110775;
	b=e7sQHL9aKTDx+/r86rU2leFYo9V1E8E4UnqKI9MjywYh+6UAThMAR3Un1x/sR/TcADBn
	 Ob28JDSRmoD/LTA+ZLNMMbzvW4MhQtFhkL9O6/mLRUKYOUyHhGYuBFeSBf4ouqI0kWJc2
	 vRnqhrBCwg8WUZwbDE20PgBaD54P3qEyps8kUVeXjpHJb9TuIVERwbVe0+sSqMzDVzoRk
	 sQ7geS6/7Lf98Yk9vELa51mdhpYd3wyVDrDygZmOIraMZuJH9aN07GxaspJE7MwOJgIRR
	 6NDWh/B/RC2nU/P0qZ20F72vAPwWKSQuSOlf/MW/ufo61OzyHAxHARNpKArFYn0aiVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110775;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g3v0cLL9jHzhIsm+reIrsXDr4erzmfDtdFInXU06gzY=;
	b=B2z/YA65y8hQMKF+gZ3NNIpFLfKNPRWWsb3wdf+qF1A+7Pjno00+6tIyuUSWySJFnP+B
	 mWe4CfmM26KlGIJXLkDqSj9yd+cKWd6FkIEdIPwcBL6E0onI98yrgUOC6Ly0YHzNr8uFM
	 xEi/V8Qzc1Ak7iHvKUfuGUfUoSBVfYcta4Q72hbTSnT8Yai9eeFVp69ERqfybb9nqQlFU
	 +bfjv3iD/9FpNsJHjMSkNYDoCBvALxQWEZfoNEZeBbHFSx63kYeW4Lc2JHzNYVUrAarim
	 b+LhFxUiafxxOj6C+FRAebLpzRmUCu3cSl9WUlAk9XT70B8ZAtvQhB+wn/u1BeAxJyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqRTe75g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFAC606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqRTe75g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4FA51F000DA;
	Thu, 24 Dec 2026 11:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110775;
	bh=g3v0cLL9jHzhIsm+reIrsXDr4erzmfDtdFInXU06gzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=aqRTe75g0y+ldue7qMvBoOLLCcdk43UZFyFnZBuPDnohlCJ6lCULI6jHod4CmHgHB
	 tRfByxV5ESFGgPTmGbHAowNMHxzTL6Kbe7n9OIIwaW2U552P9ivUumbA/ejFlJg5Og
	 0Jc1z5wsZAjTWuXL/0uAmVofwnioTyjPaLYXOd5nsspVXrdqYlSddnEpp76oO1S0WC
	 tfnlr/YtbTu0bqCj9dAz6Haxk88AnhwQy+4EOoC9X/6fKd3jzOpqMrRIGMLxrLg2iJ
	 rY7CnJZmWVEHleBJP+817KpCnsNa7gwm7+Rh0m3zx87nG3+PJkVYWLKMa+AuE73Opq
	 5P1f45mRFtbtg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:11 +0100
Subject: [PATCH mptcp-next mptcp-net v9 18/19] selftests: mptcp: join:
 explicitly remove userspace pm addresses
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-18-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4715; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2dNBou/BAcB4DqAofd/B5lbASz5rwjuYjl/KsEddYN0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/qmEXDp3/nKL+JLZUVvkcxwyfy3pYKr/kpa9Z28I0
 3rN6TH7O0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACbCcpiRoT1i6+omuYU/jGM1
 LtitdUjPTztYr1a9IIdZjY/xXWLFKYZ/Nle+a8d7TlhitjPMe8POfKv6jvI9thb3mNJXXdv8btF
 cLgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when the userspace daemon asks for it, with MPTCP_PM_CMD_REMOVE,
they are no longer removed when a subflow is destroyed.

To make the userspace PM selftests in mptcp_join.sh pass, explicitly
call userspace_pm_rm_addr() to remove the address IDs, and adjust the
number of expected RM_ADDR. No RM_ADDR is sent for an address that is no
longer used, and not announced: in this case, check that, and don't wait
for it.

With older kernels, the address is already removed with its subflow:
only remove it when it is still there. It has to be there when all the
features are expected, to validate the new behaviour. If not, the test
is marked as failed, without exiting: the transfer is still running in
background.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, Geliang's patch from
    https://patch.msgid.link/176327823995be8f450b6e654306b87e8ff23593.1782513313.git.tanggeliang@kylinos.cn
    commit message reworded, and no wait when no RM_ADDR is sent.
v6:
 - Support older kernels, and check that the address is still there once
   its subflow has been removed. (Clashiko)
 - Labels: "after rm_addr", instead of "after rm_sf". (Clashiko)
v7: clarify when the entries are removed. (Clashiko)
v8: don't exit while the test is still running in background. (Clashiko,
    Sashiko)
v9: check that no RM_ADDR is sent, not only that none is received yet.
    (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 32 +++++++++++++++++++++----
 1 file changed, 27 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 34d98ae12451..e341537d2503 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3866,7 +3866,7 @@ userspace_pm_add_addr()
 	ip netns exec $1 ./pm_nl_ctl ann $2 token $tk id $3
 }
 
-# $1: ns ; $2: id
+# $1: ns ; $2: id ; [ $3: "nowait" if no RM_ADDR is sent ]
 userspace_pm_rm_addr()
 {
 	local evts=$evts_ns1
@@ -3882,7 +3882,7 @@ userspace_pm_rm_addr()
 
 	cnt=$(rm_addr_count ${peer})
 	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
-	wait_rm_addr ${peer} "${cnt}"
+	[ "$3" == "nowait" ] || wait_rm_addr ${peer} "${cnt}"
 }
 
 # $1: ns ; $2: addr ; $3: id ; [ $4: remote addr ]
@@ -3964,6 +3964,19 @@ userspace_pm_get_addr()
 	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
 }
 
+# $1: ns ; $2: id
+# With older kernels, an address was removed with its subflow
+userspace_pm_has_addr()
+{
+	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] && return 0
+
+	if mptcp_lib_expect_all_features; then
+		print_check "addr ${2} kept after rm_sf"
+		fail_test "addr not found"
+	fi
+	return 1
+}
+
 userspace_pm_chk_dump_addr()
 {
 	local ns="${1}"
@@ -4147,6 +4160,7 @@ userspace_tests()
 		{ timeout_test=120 test_linkfail=128 speed=5 \
 			run_tests $ns1 $ns2 10.0.1.1 & } 2>/dev/null
 		local tests_pid=$!
+		local rm_addr_nr=1
 		wait_event ns1 MPTCP_LIB_EVENT_ESTABLISHED 1
 		userspace_pm_add_addr $ns1 10.0.2.1 10
 		wait_event ns2 MPTCP_LIB_EVENT_ANNOUNCED 1
@@ -4169,12 +4183,16 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
 		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		wait_event ns2 MPTCP_LIB_EVENT_SUB_CLOSED 1
+		if userspace_pm_has_addr $ns1 10; then
+			userspace_pm_rm_addr $ns1 10
+			rm_addr_nr=2
+		fi
 		userspace_pm_chk_dump_addr "${ns1}" \
-			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
+			"id 20 flags signal 10.0.3.1" "after rm_addr 10"
 		userspace_pm_rm_addr $ns1 20
 		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
-		chk_rm_nr 1 1 invert
+		chk_rm_nr ${rm_addr_nr} 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		chk_mptcp_info local_addr_used 0 local_addr_used 0
@@ -4205,9 +4223,13 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
+		if userspace_pm_has_addr $ns2 20; then
+			userspace_pm_rm_addr $ns2 20 nowait
+		fi
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"" \
-			"after rm_sf 20"
+			"after rm_addr 20"
+		chk_rm_tx_nr 0
 		chk_rm_nr 0 1
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1

-- 
2.55.0

