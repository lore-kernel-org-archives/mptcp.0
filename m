Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110768;
	b=hbWspOBcEJDZtP0HKY0+vjGc3g06HN8eZ4bDh/9m4F/xKk5lb3wK4JnxyDek+OYwSywf
	 FFPUFAqWPkRnpQC3e1ypjNSf5UGmBrgkFHh31P7j2qb+Ht/6yIOBFrCPbIx7Y6WDbk3b9
	 B0HYuW0yF2une4nSkkXr1OaASysISzXow9HVgTLgq4pIMqoSXhKpwiytg0xiKCyuWtlOw
	 F2QrbOI54wVsb1Ro2y+WiTC5hzXoRbLnWt4MbDoYvOgIEsOxL9mdabYtqE8lj1fFFYTws
	 DSqSMHV1eemB31JFuXGa8PKG2WfAkxM/CVgyqPjNDv2Ra7SAf4pxv4MTGSkTiPgiuvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110768;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1AwYRtYeM5dcJceti+uPRBlEtpVOw9b9eQl9LXBXxxE=;
	b=v9i4GcqIWfZpzzi4ZM5biJogHsUoTCRaxZ3OrHOrJoifKb7wmLdVj/jZomHqghFrf5D5
	 fBH+7vTk+co3S9Or+XpRuzNhg4rc7gZHpm50gOLgvZsPFcmBg2nQTIhr0iuSW6UleqWQa
	 efgEeHIJF22odwADX0DLE2WV5EARdG5TLrN4mIjq/Q2g8uZ4JovKZx+Ja38rDiWP4073d
	 19uh0c5GwQd8WBDOOH5og77Zbzq3ltw/uyMckK2ixBAe2UncT6Vwb4Ccb4/pgTXZtHLTq
	 OhQiakOq4GyNBUWhE7DD5e/zbGxjpKUfI7Uv318fAVamUCDZ70rB/QUpyn8ws1WeOAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka3EKI2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C613606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ka3EKI2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D82021F000DB;
	Thu, 24 Dec 2026 11:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110768;
	bh=1AwYRtYeM5dcJceti+uPRBlEtpVOw9b9eQl9LXBXxxE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ka3EKI2JLwz7iDfSpJ3vFj3V3ZDD3OlgOt9DlPq95iI7z6Jk2KjISaZ6MuBPC+BrX
	 tSI2M5ldrFEvahvEWQYy/o5OVqGYN/Na4q9izanjnjjxvos8h8eUnIC3W+d5n20sg3
	 5aH8J9O1AwOJWJePFA2+T9BRodnHVT59sFwZ5JUw6Y8tSD9/pJNaw75W8IWQoO2KCt
	 wruaUDxv0zoUmjn74V786+8YhxUy69deGqESW2Yw1uu14/OXh7quECKMU6sc0Z1uEM
	 c8q1E+nzkCUPEzPSrnkt22n5AOXhOGDhn3TFdLCPFwfYWZ36jWdy3RJknro3MmMJ1q
	 jb4R6fUFc0v+g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:03 +0100
Subject: [PATCH mptcp-next mptcp-net v9 10/19] selftests: mptcp: join: fix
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-10-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3915; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=80lDiGPLnTi0XtzH65npzc0Z3bAX4C8O4FGPB+seunE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/sn/KKiLk2VSadW6e0VMOyn1hZhpPQd786zrAv/Y5
 fR1zXg7SlkYxLgYZMUUWaTbIvNnPq/iLfHys4CZw8oEMoSBi1MAJhJ5juF/TGZKWwAr82HWjQoh
 y++2XPx/p3nujXqO3Sz3zyZcS1nDw8hwtW12RUFMT9Cvh5uTJqQIzvvgN6V5yeZrPJZH2G5cC+3
 gBQA=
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

