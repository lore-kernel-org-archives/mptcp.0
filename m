Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952474;
	b=ZcbpCK1ueqvUOewKPRyNf63A+TAoc+fr3eEIj0JcqnxYpcXQUmjaTnowRd4AqQpxzYSm
	 7KcrK9/J89cbchss1p6IadqeIlnU0Ltbp6DBD7hy9YAk6ZGfDYFBR3+mdLQAAiyLlCr33
	 RQnUC0TLq9uli2ePLfdxS2vsNPHXX/dJKUboiOlivPETNcoNOvr8ujqvOx69sewjN9yhv
	 oR4bEI3CaPh5Kzs2P9EmBGoI4akZKgi493W0VJ3AoP3BMqRBEcHbiDw8ugmtX4os+FaS4
	 cKixL5yo/vf0IuMqx4vuHZSWJXl+kfTdGwv9HomzZZld90oVSJMaGUwfAT8qIrjawiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952474;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=SSwwpa6EeoJdtXO36DQ9TEbZ0NHkISvVCASxjc0lMXk=;
	b=nZ37U6pRgI0B2JpDclsG0mk/EY0v17QfvRCpwir7iXLbIM4EU5BzZFQBiB2eJnXY26Bd
	 RxvpDwtMsjDCYtCDCim0Glgjr8O21ptsR3lHRw3fAnhmXsRULz6cOA9X/LQSYaPtONCaE
	 LfCitO5k5XDNd7hlFwFSSqo02SQ4kIUj7CdYog5rzgTbNSxVZvuk08mdFexOIz05XJStn
	 GYDVIlHyRW0F/3vND3XmIpK8ruO5JuVBKnf1uYkUHmWZraYb5XmY+8wk/04Sx1qzy41nQ
	 X1bLM6GoKSzOjpt8qQNoSXtcqhu2IoTCnNgrLuOMdVP1meNFM0JMW1hNwq4Rb94y2ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqnd+EIb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDBCD606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 15:14:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqnd+EIb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 540851F000DA;
	Tue, 22 Dec 2026 15:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952473;
	bh=SSwwpa6EeoJdtXO36DQ9TEbZ0NHkISvVCASxjc0lMXk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fqnd+EIbgXyKMVObfWyRYA/M/ky/JNQH7COHGo1r+2nsdkWfsNBzQ9lF5NVl8NkLe
	 gnPZ74oK2o6t0JK2NPjlKOXFgaTf3+WjRthQ5FBptKVf962uagaFtW12ol76hDoZLp
	 rhmgnOVpm15+nxp1wpdRGihQ8fXAiXUOD3GLHyKWwRieBkC1AGAZEn7gyZdJLrS7he
	 NOXKsYMbzBQzcO7RwUxuJr/WzxpKPM1vZgZUrwqnEGts8XhBl40RN5f1v2gdVfb4P2
	 Qy+/xAS3DGZnNh4wXKuwXPnnm3WdLNaMIkL5GIemIIiJoYWcL5hl3Ww+gquGyuYBoA
	 OW1My9+hl2Wcw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 16:13:13 +0100
Subject: [PATCH mptcp-next mptcp-net v8 12/16] selftests: mptcp: join:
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
Message-Id: <20261222-mptcp-pm-userspace-id0-case-v8-12-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3070; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=OT7EZHV21LKOw4s2v1wYSxHLWv+ela9bcoRqr0CiaDo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1Jp98Ue16XmvihU0eb5ZtYHN4bG30N6MiLMeYLz785
 50PDNknOkpZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACby9gkjw8xDPvk8vyerPjvG
 /ktH3LYyLH3JbfGnXHopa+RUF68sCGJk+LOWr2nesdU32AtWL+70ibf7EiW+WDNvKfvqm2uDorv
 X8wAA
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
index ea1cf45f3682..375e495d0ab0 100755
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
@@ -4172,6 +4172,7 @@ userspace_tests()
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
+		chk_mptcp_info local_addr_used 0 local_addr_used 0
 		kill_events_pids
 		mptcp_lib_kill_group_wait $tests_pid
 	fi
@@ -4193,6 +4194,8 @@ userspace_tests()
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"id 20 flags subflow 10.0.3.2" \
 			"subflow"
+		# check this address is not affected by errors at creation time
+		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		userspace_pm_chk_dump_addr "${ns2}" \
@@ -4203,6 +4206,7 @@ userspace_tests()
 		chk_subflows_total 1 1
 		# check counters are not affected by errors at creation time
 		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
+		userspace_pm_chk_dump_addr "${ns2}" "" "after error"
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		kill_events_pids

-- 
2.55.0

