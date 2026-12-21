Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851153;
	b=RkKGgfdYDYONHdeQWNMoe0wnyyPwXdhwgdcDnPeZtz4jbR6KHqLtzvpc80KAEiA3eKbX
	 zfNSkGx+2bm8SA94TK7Lg98LbTa+LwDlFWrtWNC0Db16ccGKKmJp/HMiX813PSYISjDN2
	 KLBLQWJvC80SJ2Zn6RDXlg8OD0iA7SRAEHFeprKVMy8fguNN+zSFhP17bL5n15WXyv4iy
	 5VrNqRYFktzO6QnnhMtIbib3YRivjF9HFbhg1o7pxUnLY0rLmAmMynPE28sENyUhtAeEE
	 voN39ZvhUzbno+5SqIRZRq7HHrXYJ8hV15TVkEUK2JHGPy4CR/O4Tf/dowSKhKqZ+XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851153;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=P4b5g/8Ikfc8iZZmPXuZRd9PReoAg5dimK/A4CdQEmY=;
	b=KNksZtK5J45QIf7fSg1BaUSJmg/+3lVlg3JZD0w8VwtPoGQEpUIC/onnezcPzBAdnOOL
	 iWwuHfQwZH864QOjOM98sfW+TYc52z31y4vlveQA+6XgdqDCn6LvrHYtv472t1hRO9bui
	 LJ2JTtyn51le6J307n5pxbi/RoH7XEAHeTiZVRJs9Ttuqp9W1WseVawV/vuUmKiSvyh8Q
	 YFxhMFGI3drZoAL/9waFfJRWLXQVx0Ax5QU+LUZGt8zXnjelcILQ8Z0F13jDo4U+1VQl5
	 q84uhP59aSTJ1UqsQp86iidI9Y01igaz19dWuiGSVzw082rL4leN61571f7CGQ8GhuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbEJNol1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AB3A606A33A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MbEJNol1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42991F000D9;
	Mon, 21 Dec 2026 11:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851153;
	bh=P4b5g/8Ikfc8iZZmPXuZRd9PReoAg5dimK/A4CdQEmY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=MbEJNol1+LjS8ewIj2pgASctxv7bvPxNrFkNZijjiVgpSVtAOnysDPFYuDaty8HkU
	 ppDbAQPXR5RU0g2IaXnKUdkpZ2M64RlgeJ/+LAUiPjf+OxkM1jyIYfwEFYtvW66vfr
	 rDJ7hIFx17dZJdstsbDA2XiT2szz0WibAEmZskW3MyACsyyWQlIjv+NJPjYt2zifWC
	 KklZKS1dGBYxP0owPgOOlU9Sf1LaBbvS8kidGK2eMtHq/qdQMnpq1UTvguRK9NLmGL
	 QxEkbHMLTI5kW3+3JUFWcN3kFnBlgfWNLiuBZQYN1slTqx78Ly2hutP5R6KyzqFnqK
	 SfjUayKz9iAWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 21 Dec 2026 12:05:26 +0100
Subject: [PATCH mptcp-next mptcp-net v7 08/15] selftests: mptcp: join: fix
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
Message-Id: <20261221-mptcp-pm-userspace-id0-case-v7-8-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2720; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=rJ2h+Skn3UPH0lK74raD32klDn7fGrEfvyIX7H0MD5g=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLI1OZh/vJ9r+HG13/PqA63Konw/k+4zVB8TV524PPpzD
 2tDysbDHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNxS2FkOH/ZYMM/dnennxkh
 s2qZHAQ2/dVRsltudfBlegZn5J89dxgZPnIa8sryVJ+oXcoTKfxFxPmyw9dHG837s/3WVaqlTlr
 EBAA=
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

This timeout was also giving time to the sender to close its subflow
before checking its counters: now explicitly wait for that.

This issue has been found by an AI code review agent (Sashiko), while
reviewing a patch adding new calls of this helper.

Fixes: 4369c198e599 ("selftests: mptcp: test userspace pm out of transfer")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v5: new, for an issue found by Sashiko. For mptcp-next: not urgent.
v7: wait for the sender to close its subflow. (Clashiko, Sashiko)
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 04011c6ae988..ca1048705fe5 100755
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
@@ -4162,6 +4166,7 @@ userspace_tests()
 		userspace_pm_chk_dump_addr "${ns1}" \
 			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
 		userspace_pm_rm_addr $ns1 20
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
 		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
 		chk_rm_nr 1 1 invert
 		chk_mptcp_info subflows 0 subflows 0
@@ -4273,6 +4278,7 @@ userspace_tests()
 		chk_subflows_total 2 2
 		chk_mptcp_info add_addr_signal 1 add_addr_accepted 1
 		userspace_pm_rm_addr $ns1 0
+		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
 		# we don't look at the counter linked to the subflows that
 		# have been removed but to the one linked to the RM_ADDR
 		chk_rm_nr 1 0 invert

-- 
2.55.0

