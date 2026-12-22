Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952477;
	b=FX/2uZ4riUK/gyx/+3EO5QUTMufTdzPrJbLiC8VD2XBEuhGyoka0+VqK1k7fCaB4IyKa
	 hjt4N9246HwrtU2weFcNqDs2vZNaJ6okZxt8xJ9I/Z6XY+kwck2Nw9qZn5r0yyq907WBc
	 fFNUnjRweVj4G7Zoi9Q3T+x18DD3MD+uyVPSOUwp4ZDMBbd0JnxPv9UAm7jrOz6Xue+TU
	 RIUkgtk+pqXXUFPCeHGy0BJcmfhNamvO8l6a5zZbyD4ZifSJ2gl8HarSVSJfWH4dbdNR0
	 Nb50WgpNHVEoI37QXalFMJhHEQ+r+EqoGAIskhB7BRJCMw1eOncleCeHUukr6cMrJYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952477;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yRmDr2XrJ8Gc2ysPoj2R/pBtDXa/e5l/drMQGxsvKjc=;
	b=VJVhygYk0SNTpWXRA86rxjgfcggRvkX59j7uLVKNEuh7GAlPPxioFNEMMR+Ju/V8pSQB
	 y7Yn/IQrE1jq5pSqEv1+hlx/oM8wstMOzFh/iWNDvsyNtcc077UMWrahWgpS5pnUSfh0V
	 /m+gzjM9mr2vO9/Afa/bB42Re/kd2z/xSJEeqv5hvPy7WyoJkvrkv3EG9qbfRqKNlDrpz
	 BaFyTM2QaNnfHJipfvbGRtNaTeWR+JHz+PDvuG0nSaKjm3CD2Q2docNimCzpLiZ26+NUP
	 9Drr/eDa4Mtja1yF2mC27T5iqZIYvwgMwo6nAX96YU5KsMoEChmHj30+uVfDXZzGmZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUEeKfh2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0970606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dUEeKfh2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9EB81F000DA;
	Tue, 22 Dec 2026 15:14:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952476;
	bh=yRmDr2XrJ8Gc2ysPoj2R/pBtDXa/e5l/drMQGxsvKjc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dUEeKfh20DPS3YQ3MrMSaVYVadqa7yeehF32S0sSrimScUMDMybgbnrvlYyABzfTH
	 swTEjoUqQQRXub/asorlrmodEUbv3G/ygtjtde945Tw31s4Mgx+q5yzFhmvIFzu8bc
	 14os2vM+UR7s84ViaEc5a3SMt3McfvHjA3Vxhb5AnBrB9vuxkWM9tiaNXSbk1D2qCX
	 8bTrSZO5CVxPJHUkcwI9UAI6u9vwyg2YUPV9+xSD3pVK2WuFq5xVclja2ECDKj4Ftb
	 jBaK7yeZ1kgK74HKWOa/cP4pxo1b1XroKoRbfLPWXh2vaxvc9wTvaphDXtIbAe1fwb
	 ZwsgBwqXkKrRw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:16 +0100
Subject: [PATCH mptcp-next mptcp-net v8 15/16] selftests: mptcp: join:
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-15-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4644; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=/oVNHd1RjlJ0DtsadIEXkV1yWj7le9RUw6QyhVBbk+c=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp8uflo9tc/irnaJ89K4ExLb2RPfS9o1qj5ezKDG+
 uzp3vaSjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIlk32RkuOFw4J58ifrHT+/e
 3Txw9YX6tdMnztjxLPgoozfvkm5h20WGf5r/F7+5xT1XyHzfx6QbRz9tySx78+CJs57TarmTxxe
 qXuAAAA==
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when the userspace daemon asks for it, with MPTCP_PM_CMD_REMOVE,
they are no longer removed when a subflow is destroyed.

To make the userspace PM selftests in mptcp_join.sh pass, explicitly
call userspace_pm_rm_addr() to remove the address IDs, and adjust the
chk_rm_nr counters to match the total number of RM_ADDR sent. No
RM_ADDR is sent for an address that is no longer used, and not
announced: in this case, there is no need to wait for it.

With older kernels, the address is already removed with its subflow:
only remove it when it is still there. It has to be there when all the
features are expected, to validate the new behaviour. If not, the test
is marked as failed, without exiting: it is still running in background.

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
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 31 +++++++++++++++++++++----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 375e495d0ab0..65d7fa111885 100755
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
@@ -4164,12 +4178,16 @@ userspace_tests()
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
@@ -4198,9 +4216,12 @@ userspace_tests()
 		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		if userspace_pm_has_addr $ns2 20; then
+			userspace_pm_rm_addr $ns2 20 nowait
+		fi
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"" \
-			"after rm_sf 20"
+			"after rm_addr 20"
 		chk_rm_nr 0 1
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1

-- 
2.55.0

