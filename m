Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546074;
	b=vYji5L8PUDJWkcOa1k06DC7v+VmBbIUDUfNN3NilXf7kKodnjkLGv6jZnwoADBK8KkPb
	 xcIVxpgNlVYIdN03wXsRaKHdKXtNvlhglKEO0wfALWUzPrEEVDlaxEn0C95YgL+hwYYGQ
	 U1J0GAc8XYZMlyMRWbg/iCRpR8M7h778Mw7r5bt7l4iQlYeZ6R3DMe213Xm1Oohebopp1
	 wMDZaqeAbOVtiZxCKNkbkKPnLf4bbcjH8Jmjx8QPBm79QtDYeLYwJbtmTF/8ZJTXJ+5uN
	 LGZygFqQR5z/r61aAMLhOet1me4mgEGkh9DiDsNQ4s0EHOQ89k8rVZTVft9UdZGpQow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546074;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Pm47E3SxINGYjrtcVe+uzh+OCcUCBaH1Xhfz5v8Rb3E=;
	b=Z4pzWM3ymviGd6N640RV1XgD9WtNxMbZ2Pg+loEkCmxZK4Nj4FTDzDJivw5Hi4GNj8p8
	 N1WgA0pYtC7YSFu0QTURJDwb68gorJUci7KPjvdYOhll/nP/Lm9GX+7lhkwN2bZ8qbXCn
	 OCpz3C6qBtgQLuNiVCeNGiTi2q7WhFqMFN2kxVNn6W40VnGdxdptfgixdL2Lcp61s5RJB
	 QfB67exGOk6xVh5kQ+Y24QDrlr8WVXkiM2Am4HZPBCfzC+yUOr3KH4NVvsg8h3KC8e1hl
	 2aGVuw00tPCRq18bjKM/8DbKvqzrSWd8HsO5I71PVISK9LAMmZFF/U1NaUimz6PmomA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V04yQDqj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2223D606A330
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V04yQDqj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2341F000DE;
	Tue, 29 Dec 2026 12:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546074;
	bh=Pm47E3SxINGYjrtcVe+uzh+OCcUCBaH1Xhfz5v8Rb3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=V04yQDqjep8EP0SbvnPRO8UxK9929065QnrA6Oy8bYBWqyE4pmYWn0eChKHPQ2T6Z
	 6DW1tC6xsuFCLMiDh/wy1L/uObGvy8ew6jCxVRwbpOCYZ2MB/eKGJE5Z+uYSV3zf0r
	 /n/ZxPJHbgxN6/R0vgUvaYXcMxmZw7avjvnl1Ha0dEEyBV++BIZGCtdQQB33kqcktW
	 iWrdXVj6FiQxeCmSPR65vKaGsw4ymLwrzLEEKAGUx7uteoveuQr/I6K2P1nDHCeqaG
	 ryLQnJMjsOvk2SAqE5qQTAMEExFLYqoOwsFo03fld/Zk9O/EtEUjmxbutz5MYxz5oP
	 b3xLUpqnUcvWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:06:15 +0100
Subject: [PATCH mptcp-next mptcp-net v10 10/19] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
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
Message-Id: <20261229-mptcp-pm-userspace-id0-case-v10-10-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4025; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mtd8NJxbYEyApaWPHbG/hqE5nsldfgh0f8w2SLjDx7A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNF3XJNs3MNL33jOXo6f6jqorea4U1vDbGCdZN+bz01
 cOv3x5c6yhlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZhI7DmG/0mS717PMVTme7M8
 aM3mVtnuJKEdqa0LH8lmzzwxf9Mj3RsM/3R6PjbtudCg+UXlhVw9w0ztTQkTDvjGNt6/dq3y+aM
 AXhYA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

After having sent the RM_ADDR, this helper waits for the RmAddr counter
to be incremented, but on the sender side, while this counter is only
incremented on the receiver side. Each call then waits for the whole
timeout, more than one second, without checking that the RM_ADDR has
been received.

Instead, check the counter on the other side, as done in
pm_nl_set_endpoint(). The wrong side has been checked since the
introduction of this wait, which was simply skipped before commit
9168ea02b898 ("selftests: mptcp: fix wait_rm_addr/sf parameters").

This timeout was also giving time to the sender to close its subflow,
and to the receiver to close the one destroyed just before, before
checking their counters: now explicitly wait for that, also in the two
other subtests destroying a subflow.

This issue has been found by an AI code review agent (Sashiko), while
reviewing a patch adding new calls of this helper.

Fixes: 4369c198e599 ("selftests: mptcp: test userspace pm out of transfer")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
The event is sent just before the counters are decremented, by the same
worker: a race is only theoretical.
v5: new, for an issue found by Sashiko. For mptcp-next: not urgent.
v7: wait for the sender to close its subflow. (Clashiko, Sashiko)
v8: wait for the receiver to close the destroyed subflow. (Sashiko)
v9: same in the two other subtests destroying a subflow. (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 04011c6ae988..605991b908f6 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3870,15 +3870,19 @@ userspace_pm_add_addr()
 userspace_pm_rm_addr()
 {
 	local evts=$evts_ns1
+	local peer=$ns2
 	local tk
 	local cnt
 
-	[ "$1" == "$ns2" ] && evts=$evts_ns2
+	if [ "$1" == "$ns2" ]; then
+		evts=$evts_ns2
+		peer=$ns1
+	fi
 	tk=$(mptcp_lib_evts_get_info token "$evts")
 
-	cnt=$(rm_addr_count ${1})
+	cnt=$(rm_addr_count ${peer})
 	ip netns exec $1 ./pm_nl_ctl rem token $tk id $2
-	wait_rm_addr $1 "${cnt}"
+	wait_rm_addr ${peer} "${cnt}"
 }
 
 # $1: ns ; $2: addr ; $3: id
@@ -4159,9 +4163,11 @@ userspace_tests()
 		userspace_pm_chk_get_addr "${ns1}" "10" "id 10 flags signal 10.0.2.1"
 		userspace_pm_chk_get_addr "${ns1}" "20" "id 20 flags signal 10.0.3.1"
 		userspace_pm_rm_sf $ns1 "::ffff:10.0.2.1" $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		wait_event ns2 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		userspace_pm_chk_dump_addr "${ns1}" \
 			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
 		userspace_pm_rm_addr $ns1 20
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
@@ -4189,6 +4195,7 @@ userspace_tests()
 			"subflow"
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"" \
 			"after rm_sf 20"
@@ -4246,6 +4253,7 @@ userspace_tests()
 		chk_mptcp_info subflows 1 subflows 1
 		chk_subflows_total 2 2
 		userspace_pm_rm_sf $ns2 10.0.1.2
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		# we don't look at the counter linked to the RM_ADDR but
 		# to the one linked to the subflows that have been removed
 		chk_rm_nr 0 1
@@ -4273,6 +4281,7 @@ userspace_tests()
 		chk_subflows_total 2 2
 		chk_mptcp_info add_addr_signal 1 add_addr_accepted 1
 		userspace_pm_rm_addr $ns1 0
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		# we don't look at the counter linked to the subflows that
 		# have been removed but to the one linked to the RM_ADDR
 		chk_rm_nr 1 0 invert

-- 
2.55.0

