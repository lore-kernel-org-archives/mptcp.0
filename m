Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546449;
	b=qxp8j1QU0HzsWbIIXYzrcNZnI/7LeYUzsYTBNyuRzywoZkJCFPoGmc6IeO+nEirx6Jo5
	 1l+Snh3+jnA1p8+pHnDzOjN6LTHbEx3NTmLpXXTUpZ8rHkXnoaCGyt9NFoZt4FW+CH3gg
	 J0V3KrpSMYmcI1olMQU9ZiF2Asruz1xUBteGNPZ93Q/J8jcOt8x2pWPr6sEaqh8WVgB2Z
	 UJ88LoBYrJpk8HtpWGt2NxAYk9aMWMkzFrGvRKaHM1bOm1IrI2DsDXRLlrVXK8OZAmLjJ
	 prNAPsxJZUsGFw41C7i2ces6ByfDjhNBdJXj3ea0uaRFOeRFs2azmUqTQC/kcVTVtjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546449;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=X8/lUFHP22zDC7xscPd9Q3G6InJjUk5JOKcdCkPE4+w=;
	b=yXoJF/0+9ok9mnzxxKXnMN/A+A6MZOtDD6jad6wSI4lV8ho3TTwWTKtFmI5oUNHyGNWI
	 cnBadljCB2vTYd7ecE77ZzaPKrI6WRQNoHMpF9PA4guIL00dHtC/gvx3tT1kI1voPZjsC
	 du94Omu/ILr6ZE+bGcE3BOnHZN/WFqBM5GP21gszEFvdGO+KnrDCu+zvF30EHpqR8xwoB
	 yvJEcdB96qFck+bB83OV8Zeh5DSEYqTdZmo/R7K9smbI0sCeno5jgWhXMBZgsLL/IdAJ8
	 16IMW8IndV91OnTdSniVYbnGo3gXIiDA3un1Zl3RaJ1lempMJoHKbzqz2Lz2/qGglqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amWyVycc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ED4606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=amWyVycc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D83051F000DB;
	Tue, 29 Dec 2026 12:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546449;
	bh=X8/lUFHP22zDC7xscPd9Q3G6InJjUk5JOKcdCkPE4+w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=amWyVyccZ5xW/LAdXIhzv+Q/lNBxUKhbgZbSCFsxRL8G7Uvn0fR1JigVww6vj9Y6N
	 KHU/95BwUROR43khcU+oJVDCS1SsAVFSuvUoCt9S6702f3fNp4NYPR4TL8DeCewYlW
	 a0vEzuDrYJWF1JWPtf9ypqIf05sbGKigUYE1ML1hLE0pzUYFdX7DFE2pIrvLRdevbl
	 zhL/amd5FeNcv8EgajVDZOtqmLcm4bBWz9rFv8YNmJz9IO9+Qgu3JiFkoeIf5QayD8
	 vR0SI1KjMUyS3f+jtFDnPpvipT+TNgPZ9H4tr2wFeaxpyxJX+CFEwOvW7AaMlKOdgj
	 +UQrBh14m/UQw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 13:12:26 +0100
Subject: [PATCH mptcp-next v8 6/9] selftests: mptcp: join: adapt to MPJ
 rejected earlier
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
Message-Id: <20261229-mptcp-reset-mpj-early-v8-6-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5751; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=COJ2eaS63Umx3L0ZwiWNxwaocTWGY63+PtgjWDFq/sk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNl7Aa+j/4+XX5p10zVXI9f+Rfrzf5z/3z0QUF25fxP
 2cZpDl+6yhlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIyj1GhsuXxA9oPtts7Dz3
 fKeIEudnhmS31kN125kCG49bSAhkRzP8s/+dV/a1oP714jMmW/Q0tM99/NIbPnfzq5v3e6RM1Hh
 nMQAA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the previous patch, an MP_JOIN that is not allowed is rejected
when its SYN is received: no SYN+ACK is sent, and this is tracked with
the new MPJoinDisallowed MIB counter. The subtests expecting such joins
to be rejected later, with the MPJoinRejected counter, need to be
adapted.

This early check being racy, a join can still be rejected after the
SYN+ACK, if the second MP_JOIN is processed before the end of the 3WHS
of the first one, which completes the limit of subflows. In this case,
the MPJoinRejected counter is used, as with older kernels not following
this new behaviour, which also need to be supported. One exception for
the SYN cookies case with older kernels: the reject was already done
early, but MPJoinRejected was used instead. The extra SYN+ACK tolerated
with SYN cookies are now only accepted with these older kernels.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v8: only tolerate extra SYN+ACK with SYN cookies if the new counter is
    not available. (Clashiko)
v4:
 - New, split from the previous patch. (Geliang)
 - Only tolerate joins rejected after the SYN+ACK when other joins are
   accepted, the only racy case. (Sashiko)
v3, in the previous patch:
 - Tolerate joins rejected after the SYN+ACK, as the early check is
   racy, and avoid exiting silently when the counter is missing.
   (Clashiko)
v2, in the previous patch:
 - Support older kernels with the previous behaviour.
---
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 49 +++++++++++++++++++------
 1 file changed, 38 insertions(+), 11 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 8ba3b00bf1e4..f4a1182c7e7a 100755
--- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
+++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
@@ -78,6 +78,7 @@ unset join_ack_no_mpjoin
 unset join_ack_no_ctx
 unset join_not_established
 unset join_no_id_found
+unset join_disallowed
 
 unset rst_md5sig
 unset rst_dss
@@ -1595,6 +1596,7 @@ chk_join_nr()
 	local ack_no_ctx=${join_ack_no_ctx:-0}
 	local not_established=${join_not_established:-0}
 	local no_id_found=${join_no_id_found:-0}
+	local disallowed=${join_disallowed:-0}
 	local rc=${KSFT_PASS}
 	local count
 	local with_cookie
@@ -1613,14 +1615,32 @@ chk_join_nr()
 	fi
 
 	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
+
+	# Racy early reject with accepted joins: if missed, rejected after the
+	# SYN+ACK, as on old kernels without this counter, except with cookies.
+	if [ "${disallowed}" -gt 0 ]; then
+		count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
+		if [ -z "${count}" ]; then
+			syn_rej=$((syn_rej + disallowed))
+			[ "${with_cookie}" = 2 ] ||
+				syn_ack_nr=$((syn_ack_nr + disallowed))
+		elif [ "${ack_nr}" -gt 0 ] &&
+		     [ "${count}" -lt "${disallowed}" ]; then
+			syn_rej=$((syn_rej + disallowed - count))
+			syn_ack_nr=$((syn_ack_nr + disallowed - count))
+			disallowed=${count}
+		fi
+	fi
+
 	count=$(mptcp_lib_get_counter ${ns2} "MPTcpExtMPJoinSynAckRx")
 	if [ -z "$count" ]; then
 		rc=${KSFT_SKIP}
 	elif [ "$count" != "$syn_ack_nr" ]; then
 		# simult connections exceeding the limit with cookie enabled could go up to
 		# synack validation as the conn limit can be enforced reliably only after
-		# the subflow creation
-		if [ "$with_cookie" != 2 ] || [ "$count" -le "$syn_ack_nr" ] || [ "$count" -gt "$syn_nr" ]; then
+		# the subflow creation: not needed with MPJoinDisallowed
+		if [ "$with_cookie" != 2 ] || [ "$count" -le "$syn_ack_nr" ] || [ "$count" -gt "$syn_nr" ] ||
+		   [ -n "$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")" ]; then
 			rc=${KSFT_FAIL}
 			print_check "synack rx"
 			fail_test "got $count JOIN[s] synack rx expected $syn_ack_nr"
@@ -1701,6 +1721,13 @@ chk_join_nr()
 		fail_test "got $count JOIN[s] no id found expected $no_id_found"
 	fi
 
+	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")
+	if [ -n "$count" ] && [ "$count" != "$disallowed" ]; then
+		rc=${KSFT_FAIL}
+		print_check "join disallowed"
+		fail_test "got $count JOIN[s] disallowed expected $disallowed"
+	fi
+
 	print_results "join Rx" ${rc}
 
 	join_syn_tx="${join_syn_tx:-${syn_nr}}" \
@@ -2180,8 +2207,8 @@ subflows_tests()
 		pm_nl_set_limits $ns2 0 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# subflow
@@ -2210,8 +2237,8 @@ subflows_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		pm_nl_add_endpoint $ns2 10.0.2.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 2 2 1
+		join_disallowed=1 \
+			chk_join_nr 2 1 1
 	fi
 
 	# single subflow, dev
@@ -3546,7 +3573,7 @@ syncookies_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		pm_nl_add_endpoint $ns2 10.0.2.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
+		join_disallowed=1 \
 			chk_join_nr 2 1 1
 	fi
 
@@ -4092,8 +4119,8 @@ userspace_tests()
 		pm_nl_set_limits $ns2 1 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# userspace pm type does not send join
@@ -4116,8 +4143,8 @@ userspace_tests()
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		sflags=backup speed=slow \
 			run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 		chk_prio_nr 0 0 0 0
 	fi
 

-- 
2.55.0

