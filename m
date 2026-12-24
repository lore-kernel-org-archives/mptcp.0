Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798110771;
	b=ogzpaAq+WXUIVuUp7k6Fev71moYYnRs8yMdDezwwzX/HEUO+iJjriY1AZnxGAyM54vIK
	 J0wfz7uZqs11n1GdzIYoebjE/7NlfwdAyFrVxwhi+EAJ3yUWZuRy8GK+cHO7bjzP3N07/
	 2wH5nowNWjEytLTgFVbn5nOXNKR4Z4LBnMQ5F/I5f8j1IDz7WAg7nMT/S9SZjz2jfWDno
	 4Mc5PfeRcV5poXPIOJ2a9jsALToCq0aCbugnAhKXI8GN5/o0+KENfrQY7Py9+HtM9RriR
	 12pO/DjxrhLbE6+rjt6DEow/0u/tR6ZplSUtvqnGllyme3tb/Kl0MgStBzDgIs65hEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110771;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=vtPE33CWbgy+YGcACh/FrM6xPraSqaIQDLtowbyxCLw=;
	b=ZJgU8XjOCPS9WJNCKLXoLB0E/G4rEXG8Ofppa75IqofaPc56/DYOrl4WNozbretyQFnW
	 9N14LRAf5GJDyU/h00rxuJZhxhnFRoUvTwYGCq0N12PGZjWrNYamwf/qZqjxpgsVE1cDC
	 G7RUO4Wb3zTCOoEsNMkrfokmty8X6yOLR9I7+AsDDurrzqr0hTwBPbW3gdTptkell/r7o
	 o+CmG6YfoI9VF1qJPKZ/gBKTOsQVvs7z2Cwv3n4fpEIgG9rsBsOHEt4+A8374Pd8TdIm2
	 5Fc9VpYjJyzGu7QdlVyC5eG2H9QDyVcetZJbst4R+wEwrGdC/2RhPaXPWUdCB0/QcrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmYpn1yP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41F3606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:12:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TmYpn1yP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B9391F000DE;
	Thu, 24 Dec 2026 11:12:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798110771;
	bh=vtPE33CWbgy+YGcACh/FrM6xPraSqaIQDLtowbyxCLw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TmYpn1yPGecuuE7fODGIIGQEj4SmR9acf+ggOPyLigEC24tPfbgh1+tefp1ETJs9g
	 a4+xUoCEL2E/H6Hb6W7esiEMXQbwMHRioB0JbRhVuQEl+hCX3PDHn5twXyj9A995Y2
	 O5NURsGjCA43Pft4WPlkdEH5/+0xFc2yblr7MMQbG5WG4DG15LIoAnFkz+A9NwjBb6
	 UaguF+BIKqlxXiLXLnt02whoCnMAEPRwWEtVgJtJq0Q1GkKJtFSTOUgYdQbt7ASsMs
	 OOGF8xcFZRn1IkC22PP5lyDwj2aZPbKFvHMH4difI0hn4sXtVwxivQvVR7fj2IZkSr
	 kBmIW89QxGbyg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 24 Dec 2026 12:12:07 +0100
Subject: [PATCH mptcp-next mptcp-net v9 14/19] selftests: mptcp: join:
 check userspace PM local addr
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
Message-Id: <20261224-mptcp-pm-userspace-id0-case-v9-14-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4028; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=DWSbFpc3YG4C/8Lm7OrS/uauSSucxW8MNNxc9NQfEBs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJ1/inybv/0ObnTyMKl+fNqvSyGB6EGX28vCsrWKZCcf
 7xeUz++o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCKfDRj+Fxwy9AnjZ7GIPLi6
 eoHOpdW+ncmNhxpVDINfMy9dWsSUxPC/xp/hwOeE7gWrNLh2M5wO/39PIuLrnaX3zas2qvg9etH
 CBAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Extend two existing subtests to validate the commits "mptcp: pm:
userspace: decrement local_addr_used when remove", and "mptcp: pm:
userspace: keep known addr on connect error":

- "userspace pm add & remove address": the local_addr_used counter
  should be back to 0 once all the addresses have been removed.

- "userspace pm create destroy subflow": when a subflow cannot be
  created, the entry linked to its local address should be kept if it
  was already there before, and removed otherwise.

Without them, these subtests fail with:

  mptcp_info local_addr_used=0:0      [FAIL] got 1:0 local_addr_used:local_addr_used expected 0:0

  get id 20 addr                      [FAIL] unexpected returned code for 'userspace_pm_get_addr ns2-4d0JAb 20', info:
  netlink error -22 (Invalid argument)

The 'Fixes' tag here below is the same as the one from the previous
commit: this patch here is not fixing anything wrong in the selftests,
but it validates the previous fix for an issue introduced by this commit
ID.

Fixes: 24430f8bf516 ("mptcp: add address into userspace pm list")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6: new.
v9: name the validated commits, also check the counter before the
    removals, and that creating the wrong subflows fails. (Clashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 605991b908f6..34d98ae12451 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -3885,7 +3885,7 @@ userspace_pm_rm_addr()
 	wait_rm_addr ${peer} "${cnt}"
 }
 
-# $1: ns ; $2: addr ; $3: id
+# $1: ns ; $2: addr ; $3: id ; [ $4: remote addr ]
 userspace_pm_add_sf()
 {
 	local evts=$evts_ns1
@@ -3893,7 +3893,7 @@ userspace_pm_add_sf()
 
 	[ "$1" == "$ns2" ] && evts=$evts_ns2
 	tk=$(mptcp_lib_evts_get_info token "$evts")
-	da=$(mptcp_lib_evts_get_info daddr4 "$evts")
+	da=${4:-$(mptcp_lib_evts_get_info daddr4 "$evts")}
 	dp=$(mptcp_lib_evts_get_info dport "$evts")
 
 	ip netns exec $1 ./pm_nl_ctl csf lip $2 lid $3 \
@@ -4157,6 +4157,11 @@ userspace_tests()
 		chk_mptcp_info subflows 2 subflows 2
 		chk_subflows_total 3 3
 		chk_mptcp_info add_addr_signal 2 add_addr_accepted 2
+		# only displayed by iproute2 >= 6.5
+		if mptcp_lib_expect_all_features ||
+		   ss -N $ns1 -inmHM | grep -q local_addr_used; then
+			chk_mptcp_info local_addr_used 2 local_addr_used 0
+		fi
 		userspace_pm_chk_dump_addr "${ns1}" \
 			$'id 10 flags signal 10.0.2.1\nid 20 flags signal 10.0.3.1' \
 			"signal"
@@ -4172,6 +4177,7 @@ userspace_tests()
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
+		chk_mptcp_info local_addr_used 0 local_addr_used 0
 		kill_events_pids
 		mptcp_lib_kill_group_wait $tests_pid
 	fi
@@ -4193,6 +4199,9 @@ userspace_tests()
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"id 20 flags subflow 10.0.3.2" \
 			"subflow"
+		# check this address is not affected by errors at creation time
+		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null &&
+			fail_test "unexpected subflow to 224.0.0.1"
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
@@ -4203,7 +4212,9 @@ userspace_tests()
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		# check counters are not affected by errors at creation time
-		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
+		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null &&
+			fail_test "unexpected subflow from 10.0.12.2"
+		userspace_pm_chk_dump_addr "${ns2}" "" "after error"
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		kill_events_pids

-- 
2.55.0

