Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656606;
	b=2FEE9Ji5xenLb2p0bG0U595cNbMFaMUpZwSPhj2EmD/CxVTtbHYctJQBCwygM9pRXueo
	 rkO30F1mtv8RQDF3KYj1vJDO5EEfnci4eJS1KcBVMpIrh5vqPZRI73y3QHn238mEiHv5m
	 U9e7BipotQCul+rR3yQt64Yh+O70YW79UbWwImqQkWTCv+thW2K+0jFXUBQOxfttvnevL
	 XvlNncaLkAMcBYDfdLd16C5b6pKu3KuhDB+1yPIoi+cwURe6Gm82o7HHT04ZMIPSAVZ+J
	 ZnjfyAYtM2rCc3M8dvsGHxKK5yqbbd0vMZDcp54vrk+hte7V0AConO6KmZiheOh4H+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656606;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Pm47E3SxINGYjrtcVe+uzh+OCcUCBaH1Xhfz5v8Rb3E=;
	b=xEt6zvivQ9Fyrq7WJ1h+OtSznfP/8bSpOGtrW3xewL9+3rMk4mWUbNr+T+PgoXzdv2ze
	 CesFAv7aSkhFPqaPR3fH475bczRAuFg9zyc1I22q9Bo2LsTWLfC2nkxcjasWKnD7YbSxt
	 pv3usuq0vGO5V2BWh8OZ68dhAFQ3b8AkkAS4zciL8G4qpgO62F1jF8ih+BOUDuehYirz7
	 fqEK9tFDhtWvtWgHK0FjwfFr6Dp8BG9/+YFnngfdVFIce1FFHkH+UXxUATIDt5z8ejs79
	 iRATJfXkBSi5gduKLAmapnrv7waahvNg40lCerKicWUO0g2SYDGdoRssqNQdFBlOdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEIfsCaD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59466606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dEIfsCaD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C427F1F00AE8;
	Wed, 30 Dec 2026 18:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656606;
	bh=Pm47E3SxINGYjrtcVe+uzh+OCcUCBaH1Xhfz5v8Rb3E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=dEIfsCaDCikw1oZrnUc32r2+HwNpfUv/yznwFU/SRUVxupOp2JChh7IpsTmka1sXk
	 WET+g+ggBNcEF7H3Ffp0VGZqCzzDpRXcTHugK1LNf3yL9yFLVgD69RJmp/VoxYe0zv
	 5ljwz4/CdHYLISuIAUGyOO8ruodloc12LXWYb0iMnjKb6PaLhKorirayiw2dYh8lqQ
	 L2jvSWCeTy5g+lF/HyjdBBqfRKAtFCq8Ejg4bWwgaTNYh8eAcxlW9FUh5pk7fdYAB2
	 sFQtWdJRSnXg3e5qoG5sh058tqYH5RSKe7vYfzRRpTG+sg6E9p8psxyHDy2Xs6PAGm
	 FfxgmUg+yVGOA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:45 +0100
Subject: [PATCH mptcp-next mptcp-net v11 12/21] selftests: mptcp: join: fix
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-12-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4025; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=mtd8NJxbYEyApaWPHbG/hqE5nsldfgh0f8w2SLjDx7A=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg3zlZu6tPuy1mI0jJ0ThhG4TS+M5m51TjUQXX+/e7
 XOhwCWqo5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKdLYwME4s23M44YS//5t3h
 S1Pe2GdYXIzf9nZn+IVWMeZ3rHcKrjP8FQphdl+vpuL8QJBHxpGhvvTQ69XnRda6mR6arZgz99Z
 0ZgA=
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

