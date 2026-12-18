Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616787;
	b=elhUlMuG69EiXZKcdJIodQ58zRxOEb8FWgaEGRJjVXfoYnN5abP7/zRlwhd6Q0ioVseI
	 pd7kv5K/wF7c2C2NGTWVdS6b1RwmCbid3Uu4B7CwxeN80wlriMbqRGO6PvCbhe61BTdzC
	 +ksyIfSOMRcOlNZ+Gvs5Cn4oDGlWJceJmAMLk5cLTqK/a27juqi49Z2qnvgyQOjeQihKo
	 w9aB8PGWYi2mgbAhqQIQXkwVh5VoJuW1fx8vZ9CuQMCGxySylrPPuLJ7z7HP6PRegeHid
	 t3LIkEN1/UpUmWWMDpB/qeJxegwVkeQEv3Y17qFdQ+seq6ZJ+WQ3qlRHXlPpC4oA0dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616787;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hiVvmjQ5hwVWfgFKpa38XC13uSRLd2FcIXlWsbjgTAU=;
	b=4n42O1im7dk+X4b7SwWpGFnfxL9/DYZtN5gBXnmaFyBcj4wAmi7vfd0SZY2z6a2t4C/K
	 jkpuxR+YAWW1oTkgAFnuHNLRSSDlH9HtUbHD4JvLolB0DxBGB1ZdkH5dyKEL8FgxCQP+j
	 nAtw9QfonB+pQIY6LPMexWMP7RbEMqS2QQSlKZIsCdgZEIAhhF/r+sv7E0MwPSbC+BQoS
	 6i+F3hQDnpDaEa8iWdJ8vRSAWupztEA3G8Xf0iPRehuIE3/daYRqHBaXJ6amXsmSW6W6w
	 yo8iL2UEya8UDfC0tW/BiOpjN+jj/2joMRfWELfxu9UrsF0ExfAFxfoV4RpNEMB6bPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gieKjZ3v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBD7606A32D
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gieKjZ3v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A2BC1F000D9;
	Fri, 18 Dec 2026 17:59:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616787;
	bh=hiVvmjQ5hwVWfgFKpa38XC13uSRLd2FcIXlWsbjgTAU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=gieKjZ3v9k23WiDooRqyhHWsi5Wn0MZW54hcceYUvvYLb8YGjEB+rvTCBAa6QOWqz
	 /O/uHtRLyx5x8VfIANoWTKg4tZVriYYfMSnLWC4ycnsRqsvGWQsxI7ZP440XSZBvsA
	 pbvdqk1s6iOA9C6c7TVQlafLIS0nHubnlZ8oW+qlujRXhC83i9xGUOQPk0jnLsN8bu
	 nU67XXq8EtoacSl3Dw6K2rWfBHJ5eg4S7rlcysPjDyXoOMFv3y7Sa1K+CvQHXzU9+R
	 ImPGZ0ut0oBZb5Ajl5SWAYSXzV6Z9whUVnPTsA0MEjsqHcaYLOpbOqOxKUAZizwG+R
	 bjZA4pD45V8/g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:24 +0100
Subject: [PATCH mptcp-next mptcp-net v6 11/15] selftests: mptcp: join:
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-11-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3070; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=LsADCINqDkyDDWg3HWqARocjdyroGTStMk77bVi7T98=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJVS1oUvaZ8N+OdVn88Q+zZkaZLGtvWphcJnmQ7fS05v
 9ndQex9RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQuTWD4n34/vY5R6eg20Qm3
 A7guyclbJ2b5bi2dfGuB7Z6y3zM5ZRj+xy/OXzx5nrhvgPqiUw+nLlXzspTNKpw+8dSOmMkbZ8X
 ycAEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Extend two existing subtests to validate the two previous commits:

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
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 938a899858f6..a3cf414d5e67 100755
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
@@ -4170,6 +4170,7 @@ userspace_tests()
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
+		chk_mptcp_info local_addr_used 0 local_addr_used 0
 		kill_events_pids
 		mptcp_lib_kill_group_wait $tests_pid
 	fi
@@ -4191,6 +4192,8 @@ userspace_tests()
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"id 20 flags subflow 10.0.3.2" \
 			"subflow"
+		# check this address is not affected by errors at creation time
+		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		userspace_pm_chk_dump_addr "${ns2}" \
@@ -4201,6 +4204,7 @@ userspace_tests()
 		chk_subflows_total 1 1
 		# check counters are not affected by errors at creation time
 		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
+		userspace_pm_chk_dump_addr "${ns2}" "" "after error"
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		kill_events_pids

-- 
2.55.0

