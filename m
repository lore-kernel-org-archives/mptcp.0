Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616790;
	b=DFVEZ8if8TZMabMzlYvj7CoRsGC68R0ULRo5KCmAWly2R2FYRBryg35phbnC34RfRQNa
	 YAa/AZwwiNPScZVOIA+COXalQQLHtnfqP0lXjhSJo2rF5zNypwLrn/ki32aRdrkNZDxTI
	 6d0Wcxldr1kgfWoyYqZar3Xq8tpt19gBkBnSqkdAyD0UEJEA3rYou85HK3DmLd7R7EJ8J
	 1BuTCr4pUOh2SgR28xiV0bnlFjVOmqhV2P7PDia5EbaN5gojAWBY+CNivWZVwlXI1kB/b
	 SkeiX1ys/Ti9rWp3nh6i8Ug7eR7yZQEKApyHTDDslbPW2s7DYuOoyA4r9v9ISc4JjLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616790;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=+oIbGZkP+71YsFwUzaspmDFDlh9fMvuWpqHjiI9RxOo=;
	b=GwLOmfAIw5njGFkXWHiMmIKzow0SMYspxy+jXhql6FA87DzGGHxy2uihRdtWd/z0hoDv
	 Da6xuKX4DLz47VZiiDuob0lMR+og3YPewD0JVIqsS09cQdpDV2YwHSEPUj9nMyQowS4rm
	 Vidyomxibh3TDWG4ZM8KaZEgIo+Sra/9CYgs/zU5ZQSj+gj3l4wZARvcc7RJVUtPZ3m74
	 Q+Xa3jp7lvUxA53MoaLlFAEzPVUAtoWlrGR54FnsFaPOESglAAD4+bXUCBgM/69fv2ln5
	 Pn0phbPJmQCtkVX9DOOAKqwsr/HJKmTRac3PufXlfzZbO4+ATw1gLlNvsfV3v/sLD0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYsZQSrV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A3BE606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eYsZQSrV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A4D51F000D9;
	Fri, 18 Dec 2026 17:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616789;
	bh=+oIbGZkP+71YsFwUzaspmDFDlh9fMvuWpqHjiI9RxOo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eYsZQSrV9kZCi4Ce511p+EJF+7gUqc/hWZsjSoi285cSMyMcRsyJhA3W1ltyBvnFD
	 g36+pPMXWsjOcQj6LXasz9+JBNKDVbYstPHFGmXz0t0d5iAKlcWQN7IrYFnYp9CGcC
	 3dYY7OSkgoCp9UsfP8yhJAR1xmeCQDsVM4LG1pedr1OeJvqhtrOGaeGgDdmhs03k5a
	 JzXiyDnppeYynsAzV/lajCgK1BYXNyOH8Oh/NPWTQjPMLUz2iAvVc2JNT1ZkstP2FU
	 Moe5sbNUWwnTDHIK83pMH95c0nErmt2U5gh5LMP5BfBPlAQZZ/ZxLuJTOL7E5YFitz
	 CZK1NWCowQ5lg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:27 +0100
Subject: [PATCH mptcp-next mptcp-net v6 14/15] selftests: mptcp: join:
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-14-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4284; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TYiyP1rV4bbat4Dg7dZiar0X0jlA16hcCJnoxExxWFU=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS9oU9uROlYv21J74d0faQoWdhtsyqtvyojx2B54pM
 ewNO3W2o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCJPFRkZFtdsq1Eo+3P45fbi
 q4aXM/7WrWTjm6OfbP9kyYpn2rJVVxn+2Skscvn8zfViZ8TcmxxCBs5Kh9bv+3Hq5J1DBbqdTce
 KuAE=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

Now that the address entries are only removed from the local address
list when a REMOVE_ADDR is sent by the userspace PM, they are no longer
removed when a subflow is deleted.

To make the userspace PM selftests in mptcp_join.sh pass, explicitly
call userspace_pm_rm_addr() to remove the address IDs, and adjust the
chk_rm_nr counters to match the total number of RM_ADDR sent. No
RM_ADDR is sent for an address that is no longer used, and not
announced: in this case, there is no need to wait for it.

With older kernels, the address is already removed with its subflow:
only remove it when it is still there. This is mandatory when all the
features are expected, to validate the new behaviour.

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
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 26 ++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index a3cf414d5e67..56ebff65864f 100755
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
@@ -3964,6 +3964,14 @@ userspace_pm_get_addr()
 	ip netns exec $1 ./pm_nl_ctl get $2 token $tk
 }
 
+# $1: ns ; $2: id
+# With older kernels, an address was removed with its subflow
+userspace_pm_has_addr()
+{
+	[ -n "$(userspace_pm_get_addr $1 $2 2>/dev/null)" ] ||
+		mptcp_lib_fail_if_expected_feature "addr kept after rm_sf"
+}
+
 userspace_pm_chk_dump_addr()
 {
 	local ns="${1}"
@@ -4147,6 +4155,7 @@ userspace_tests()
 		{ timeout_test=120 test_linkfail=128 speed=5 \
 			run_tests $ns1 $ns2 10.0.1.1 & } 2>/dev/null
 		local tests_pid=$!
+		local rm_addr_nr=1
 		wait_event ns1 MPTCP_LIB_EVENT_ESTABLISHED 1
 		userspace_pm_add_addr $ns1 10.0.2.1 10
 		wait_event ns2 MPTCP_LIB_EVENT_ANNOUNCED 1
@@ -4163,11 +4172,15 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns1}" "10" "id 10 flags signal 10.0.2.1"
 		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
 		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		if userspace_pm_has_addr $ns1 10; then
+			userspace_pm_rm_addr $ns1 10
+			rm_addr_nr=2
+		fi
 		userspace_pm_chk_dump_addr "${ns1}" \
-			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
+			"id 20 flags signal 10.0.3.1" "after rm_addr 10"
 		userspace_pm_rm_addr $ns1 20
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
-		chk_rm_nr 1 1 invert
+		chk_rm_nr ${rm_addr_nr} 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		chk_mptcp_info local_addr_used 0 local_addr_used 0
@@ -4196,9 +4209,12 @@ userspace_tests()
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

