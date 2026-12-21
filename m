Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851156;
	b=EcVOeotziTUPWda5wDo4Vi/l0Zhqrhs8DG0hS2yzymtBVxCMHWgMWdgCIE3r5geMpLE/
	 HZTt1Y36HvJmUuXx2iwMNSOxzNnXopzG/pQOmWsHXd4Gr3uZ0dyMWdhVEYsAN+vTW65Xt
	 TX2SaaDlx1wU1OG2GDJe4DEI1IkbGJssQZHQPd8ad9fKFgZGbVUSKCJdzOmN0W4T+TG0i
	 o5ikDFD9QLij0BRl77lSUU+Gm5FqsWW9nh9PjNSuynB41GyCddVOsSgSkydq1GH1hHA17
	 1kx361Yhjx9OydB2YEwMgvTxFquOQvEBbDz5FGb+ODbke/aWXLP3X/wYppJR8UvrnrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851156;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=AjlsbuDGTW98VOaJlS7KNoB+9R/GJt+dhRR5M+R8mwU=;
	b=2qdppDfgiRyF7QOX2nGU1DvDt0gnCKoxdAkJYm4PDDaNYc232D6ZA3219RrjfZraDcBT
	 jz5pemaa88NlimvkTHkGthAxOoXNmOmas5Wus3k767bpwpgiOf8sArBqAfZTvmwCj0nAj
	 ZCsja/3HBnirEsl+/daCbljxxwyJWBmkHrQAyHyMUA61X9oWQhySiilJ9TsABIKafNL69
	 SNr4OpGWvxzH9n1VLNhbkqp41xmMmoPHktUOY9AorijF8w8xhPQSfAol60d9WkuSHYJYa
	 VLwONEQeacT1F7iDe7wBtgoeMYFk/Bk8btMlNphuNgzA2xDQ8DbPtlqImOHVCRp/YxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv5SL85e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE0B606A69A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xv5SL85e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63B761F000D9;
	Mon, 21 Dec 2026 11:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851155;
	bh=AjlsbuDGTW98VOaJlS7KNoB+9R/GJt+dhRR5M+R8mwU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Xv5SL85ejQTVMGUoxwp4Um1ZX1YMVOW/Ta4AZdsoo4KeGv7aJUg61iMoupeLoZk2b
	 w4TRANUwwwBmaNUabA/VNeFbnPbKBl+ljKefbACGvdjDWzpQZyL1VlXzzuLosy2jpA
	 kQsxLfgNXl0vS7fhLUCty3Q+xd7lZcG3mABqIt5s2bYlD3YTMBWHDkXLfko6EubwXK
	 F5gfWru7mqbvbvfRPofKYpbwg6xBJpLpYZKy5wN9G+HPxVay1FMm48TAk8dneKGjiT
	 b9oiVM+cUcXUDBJkkhkwnbORsHr9So/tt6RU+7kAsuid5+KeWH9oFbwy94qoAQkcP2
	 BJmb4ocEVvmOw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:29 +0100
Subject: [PATCH mptcp-next mptcp-net v7 11/15] selftests: mptcp: join:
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-11-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3070; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TFK18mF8HntALSFX30QI1QngyBAgEd7cv2rpVFB44/w=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1Odh+bFv4WUQzMb47+ty32dn+SRN4e55ZfFs6039Ol
 pTxpOncHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMR+sDIsObunA8cs5ReXJku
 bu7wOlP9GsdV1w0HZ11ln1y3zPpE+D1Ghg1c7wNPc7R4tnQJzF2xpvqnyI7VGSEBK7fdM3cwm2a
 4kBEA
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
index ca1048705fe5..36db404813d6 100755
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
@@ -4171,6 +4171,7 @@ userspace_tests()
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
+		chk_mptcp_info local_addr_used 0 local_addr_used 0
 		kill_events_pids
 		mptcp_lib_kill_group_wait $tests_pid
 	fi
@@ -4192,6 +4193,8 @@ userspace_tests()
 		userspace_pm_chk_dump_addr "${ns2}" \
 			"id 20 flags subflow 10.0.3.2" \
 			"subflow"
+		# check this address is not affected by errors at creation time
+		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null
 		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
 		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
 		userspace_pm_chk_dump_addr "${ns2}" \
@@ -4202,6 +4205,7 @@ userspace_tests()
 		chk_subflows_total 1 1
 		# check counters are not affected by errors at creation time
 		userspace_pm_add_sf $ns2 10.0.12.2 10 2>/dev/null
+		userspace_pm_chk_dump_addr "${ns2}" "" "after error"
 		chk_mptcp_info subflows 0 subflows 0
 		chk_subflows_total 1 1
 		kill_events_pids

-- 
2.55.0

