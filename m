Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656609;
	b=ltMowJxflP3Zhjm6XB6A1zigrdNqdZg3pFnXkw1DyIVlWsuwWb8T2bZ0rb+UNEn8mx4z
	 /5VdHei4SDCowxGeMcc7K599wD1ietlIWce06/dLFJ14xvdOC6ReCYmKG8YPAHedjo2pF
	 uVKzHhCczYYxvWv1+BILgqT3rtvmS8vbeUm6k9LFihuUd8R3vfCf+D+yBL+PNHfUaWKM2
	 80Nvcmge7hElkk3Fg/dODG7DHe2Nr4NHij5ISVs7g3oIJgCsu9xHA/3gD99nEO1resSfK
	 FfS/7ml447HcCcaUFKbDy9PWS/Na/mi90GSz7GXEAx8q4DMQzwmZqy1RB7nJ0IKge/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656609;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Tz8crUB/VjinLBysV9G6qEz2EEALz4j49LlviB7Q1Gk=;
	b=pNieWrOFoZBnQCEazXFWrz3OKpDx8b+a6PHKgcQeh1n9lrFqLH54y64zSl9BTuqAs1pg
	 IAoW/N1UFUvprm/JKLJgf8OXEw7Fcqj6kb5yyEI/7EDyQAiGxhm53V4LH0mnF0lrFfKMT
	 BluuZjWfgVaCIlgL4aeR0IHrASHuf/7OTU62Mx9lda+54Bop/LASU6ukVm0+E8wz7IXgg
	 +SSUbUpEzpz1m7xjm12/1jRCVpd7h1zy/9kqHZhQLewGCY2vaFA0r3AiRkmPzYV96YbVC
	 9U2c1qM1syJCdfd+zzaOx/xnlvKJvP/VHoY7XR8EWWvSkv58va3BKsXGu9T74kxAAMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvQdRwlK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE294606A684
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UvQdRwlK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34D081F000DA;
	Wed, 30 Dec 2026 18:50:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656609;
	bh=Tz8crUB/VjinLBysV9G6qEz2EEALz4j49LlviB7Q1Gk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UvQdRwlK5ZvAlYal+pH+gZ5Z4e7E5v6ZgI+vweUKhouD6YGd2mXMUA0epzKJrYwJv
	 sBZhZL1dUZhYmb6ojoyd2HEWbO8Oh/kyq9exJObQIOoSd8gGAikaQXHJ8GJWXXVMSO
	 Xzk0QgO7vylUCjlLHFMNINTi+ytySKsxHzKOiazWfJmuEOpaQITZaOcepZtRLPjYgm
	 Xge8wKQ11B2c9RSVlWI5/MkeHeuRy6xzBI0ANcQfYNT2QmNte+7IpxvcUhW3pKv5nm
	 u53g5fHnJ4b3WrK2BVFRAbF/baY0p0S8RBPGY/VtI0hUTsVJMXFCNYaDxGAEqL55nY
	 ul/Za8YFnNTFw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:49:49 +0100
Subject: [PATCH mptcp-next mptcp-net v11 16/21] selftests: mptcp: join:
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
Message-Id: <20261230-mptcp-pm-userspace-id0-case-v11-16-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4155; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Mg/hRHL8Qmzr7ld6bOmWc96jIi8JaXw57kft4AGD/E8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNg/wVl+gp/v82Qb3kTPe3Ps4KrS7zq+YC/13ST23rO
 bAn+LFwRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQ2pTEyTJpy7LXHUu+GbWkH
 K4KVXaYYKaf6CN8o/idoMd+0VuiPCsN/9+lZed1R94riVqc+4Zxr/UR9cWdMjcKWh78Z10aukux
 kAgA=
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
The first check is only skipped with older versions of iproute2, but not
when all the features are expected, e.g. on the CI.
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

