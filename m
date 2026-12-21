Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851158;
	b=kuxtB7hMWMVfjMq3VGb/gxjgB1x4r4gGWnIFSfdkcvRfXx4i1sbXxba/ibICj/oozrbL
	 coIvKg/iU5lTeXBpGFb7NFIWfLVlFpEpyYGWuHQi1tepF9ON7A1y3R9SGyxl0567wts4l
	 f8a/qKaVomNmZ13dM/qjQtq6E3UcpP6GM2LBJprCv9KzxDT9eyAL5Fk2QG/5aJPIUcJiX
	 JR3ZZeG24OM+nSky65mCVh0UNI1/VBdohZRNgXvuWvL8aK6CgW7ERuEDVI2gTOhk9QSaG
	 Y4pn2uHcBtLhdCYWdZ6klX/CwYVdJHQyAgOU0BJf1HbPCM9V/64e5VPoxVyxiHpU29g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851158;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=igHPmxCzhj8529h0c5GVgXYdq9W6XWzB/zdNNWtx2pg=;
	b=5MRxB+cE6tiYClsX5Kbr6tAyLaVwiSrDmDicMRoRF6DkYZUin65GO+arwAXn/ZFeWK5q
	 p2/eawG04jAwt7kmeZBKG8PSRt8SUgdPLbrsiUN/5OmFt67qXrw46W+krFvIXenlHNMc7
	 89dO5uWWmzT3q5VkzXqlT7+Ccw8vt8+1Drd1N3s1TbJAS98Mk89N5NcLVgrLhgKTe2RYq
	 U91ot8ccRYQAS76IKaTW+c9V+HeRRW5jBS/oOdlbACgXRzVjJ82KEuZgJfEKfyadksZF5
	 GC1crIlhyLMGr/ucAVA/GZzrC+1sZxgTT13aIyJCO43P0oizAnEE2d+C4KVFRTxiPtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWULcDyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7D3E606A6A1
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nWULcDyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0816F1F000DB;
	Mon, 21 Dec 2026 11:05:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851158;
	bh=igHPmxCzhj8529h0c5GVgXYdq9W6XWzB/zdNNWtx2pg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=nWULcDyn83CD4Xw6HYbk0T2I8h73d8zE4iw3M2aQrs3NfHN06EIs9HQBsTzrVoF7K
	 Oe8o5joVh76l7d7ongum2tqmAgf0ZtF2aDigsdQQvcE6JCSK7/qrhRG+aamdcFS7Vx
	 E48FhYwqs8hrBeOWXBPpMpHeKVxX0kenw9JaHkKNeH4UbIijDQcMNqZdU4SEQmQM6m
	 4GfzUAryFDtvD2+lUhLPapYTGOK2M+Jrqvqd45UCGpnTQA44TPDF/LY5pZtPVGuBGP
	 352kwrGcLCwECDYs9g/98XaEaKQXehDHKVnK6c69VD3HoRufkLB0vxiaHaHX5lbHTs
	 gSkdXUIEQnxXA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:32 +0100
Subject: [PATCH mptcp-next mptcp-net v7 14/15] selftests: mptcp: join:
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-14-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4406; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=n/I9NEt2opxfD8qod5c11NEn8ctTPZQyX0r1hsgdoaM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OTgy1WQPvI2suDvNcFn+m4/vbrE8m+1YKqbjMrlg8
 6mC8l2fO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZy6y0jw9mTCqrVvCtPGv34
 d+fEcZYPnXNXqN99yrXl0tvUM8ZPzSUZGR6YTbOaseDt5vWBYb0Rmjy7r+6u19v8eu2pT41zDvx
 b1s0FAA==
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
v7: clarify when the entries are removed. (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 26 ++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 36db404813d6..ae2e1ced8fa9 100755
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
@@ -4163,12 +4172,16 @@ userspace_tests()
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
 		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
-		chk_rm_nr 1 1 invert
+		chk_rm_nr ${rm_addr_nr} 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		chk_mptcp_info local_addr_used 0 local_addr_used 0
@@ -4197,9 +4210,12 @@ userspace_tests()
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

