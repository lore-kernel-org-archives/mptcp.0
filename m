Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546081;
	b=00WLeKTIDsWf4+gmG6OGBBWXuGDrazXtJAgkRD5Y3tw6Y8FpYzsnn/AZZ5C5HvB8C6VX
	 oeq4LjO0d1YlA0cjVsbqQLhFnFVOo8RLsjAurcqPYePeDoYHUWBayNBayaVHBe4FPzlDm
	 cmNEa462Wi19vQg+DlzdITVXqyVK9IqjwvFq67wkpUSF9wY6jEgXponXn14sVpNC8yiCU
	 7cArh/uKslutUw4x6myLJAbZCV9aj5q4tr6pl8//s05lpk1V9Qqnd1H4YYYbF4UKQL/lq
	 C439txlz+lV75aUUGBXjuFmOLs/ukn2SOEKWKnizFD9GwtlxRbS6xEw07RERJ+ihCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546081;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g3v0cLL9jHzhIsm+reIrsXDr4erzmfDtdFInXU06gzY=;
	b=dFKWyDOO2KoWKjvy1a2BoDqgfj4lLCzb/a3Gxoq1Os0h09BlFwRjsRhPJ1Mxim2o7nhc
	 IE2dZVPKG3c5W87X2HXOUGRng49u8QM0WSdLs9NoDRL1GrvmddRLSAIXe3covHIHtxJ7t
	 znbbqeb0Sbjk6lgmjllOE1AYZ/R9tRUoRek+FkEEjU7thzTT2kgHmfGoIvEHdudK+OUja
	 wHiQXjgT5OmjFDP5stL95ZtGJnxwphsY2JS5k5VZu2Gar3zRtu7Zzym8b5Dp2zHK/n/ox
	 3T29UE65Atm2ALKF05Ho9Q+TKnRgMn1Pb5/X7+Ka+nWaG4Osp3GHRDpUK2RYglfMB5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmOskey7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20DDF606A682
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmOskey7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 639EB1F000DB;
	Tue, 29 Dec 2026 12:08:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546081;
	bh=g3v0cLL9jHzhIsm+reIrsXDr4erzmfDtdFInXU06gzY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=cmOskey7Zfs9Tym/vKseoajuwQcfZLgOF2T2+Z1D96MDwqFnibjnwC90GGxyItm5E
	 VliOXhhLZ7mQkntxHvs/04UFpJey72zafLAFTESsLRiPz3chN4siJJ6lIJEHbDxGzm
	 tM5OeJYhxxfAbRAwW4kt6nXfg9puH3iCqQlAvsQDjNJ3IZHEGLo/MZnhKKwRqr79KW
	 UpWdWEY8GJgSlF6esYjKKLuBC/tkdCItRQCcChCPoQNTZYSn4rmGl+i5U1jW57wWBb
	 8Pxd43e3XNArRORq+ECxHVXD3TiQjQo1n2keuQL8gXjA5b91xjFomsbI5OdKFyBckc
	 990yGSPOkt2aQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:23 +0100
Subject: [PATCH mptcp-next mptcp-net v10 18/19] selftests: mptcp: join:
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-18-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4715; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=2dNBou/BAcB4DqAofd/B5lbASz5rwjuYjl/KsEddYN0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF/UHJVi4qBcp7+BT3dwwb9+m9hTBd/9CLn+fpTjFm
 W1meua3jlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIls/MPwP337EvWp11xz5V7f
 ST8utOXsJzlF51un/Xl3PVAuYz6pbcjIcDnz08/OIzGr79mcCjv3LY9zT8OGM1yt9b5XngZbry1
 sZQMA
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

