Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798655769;
	b=LC82yTwqTKwjtJnO18sZFDjRGJKuXdGOPoje2b5cD2R/Z3VDzW4PbSs4CyZ6Qmi1czeE
	 4iB3wUQgWUF2S0foP6qmWpGQY8jNL+I+jvwQiE5YG1wOMi+v/mTsbtamQQ/bxQqels7yG
	 khmV2ed05iaXXltrkhjfBAyrfG61alMUkfz1nHymkzHnEkH6/vXGCxIeG09qCMV+Noaws
	 VZuMBtL+AE4D0ItGHlyxqg5VdBGDliOj1BRbOEj//TNYP8JBGNOtk8JE359YmtAQ+DihE
	 kHjPNNm47njo8rHt2wT8rjUJvWc8Nf9Im1O2dj1Cip2xRJL0y5ndJD1DVSZ1olJwnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798655769;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IvZXCavj9Ql+q/0MS2RFSQQ+dIbGSAQm598sOftjQq0=;
	b=VzgnB4ceMrHtIe9g0bC9rYDJqSM/AIOK6M5Zk8dXoD6MHbTq5WIQVDNXU8LKLHEUMwaA
	 3P9NgGkJTcm6kRHpLVoKjCjhBhlgt9AAF5bHRESi5vILbQvfAPvUcKoMI93/EGAjqy4v2
	 L+OTvnTi5DWbdBo3iDKyOVZ6W2Io/bjniA+I279PQBLjxSZWjAHpfK2PGIsOHQl6b/0qU
	 tc4zzt3TYcakTExpnR/HtdMBfWJB+8x+h0xtpVE01n6iIHPxBDWuRYd2pTaLcwp/c+o8D
	 QXkNMb6jZKF+pXHqtMSGiO9lMowFKZqDo21jyIyMY/VUlMcxT+bVWuNncFeJ+PyFljQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhYwKRjf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A0FC606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:36:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhYwKRjf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A7A41F00A0A;
	Wed, 30 Dec 2026 18:36:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798655769;
	bh=IvZXCavj9Ql+q/0MS2RFSQQ+dIbGSAQm598sOftjQq0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=GhYwKRjfhtuwUlOfCGrh9PR1TaRbiekqSzl9Atymxk1S6nZCyGTsfUN7OewKggLIM
	 MRicqyF75UUl55oZEIuc69pTMpJPwb0W6XjpsGl0dS0R7Ailm2ESH7L8G4QpZBBBRt
	 LPFzBohui2/UCMultNnyX9Ma/QirTi0ALKE5I6jhcDN2km4pWUaaggh89XwTM5gaDp
	 eH5HxS03qtd52uAFAm9Y3FSTo1CX/DTRaq6L7iQS5+dys5MQjn+N0yIZFsaLpC1f5X
	 Kquiv3fnfRs29XoAoxxD32M9kv644W1tnMnSoG0h46TBTfomb3jB89REJEsCMFjKG7
	 kTR1ua3/uy5QQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 19:35:40 +0100
Subject: [PATCH mptcp-next v9 11/13] selftests: mptcp: join: adapt to MPJ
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
Message-Id: <20261230-mptcp-reset-mpj-early-v9-11-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4380; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6VvEO94H71SmUmOjrRsD3F1mSmliIedeYcKlpi96fp0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJN/Tm5ezRC/+z5mHvVmP1i8VfxpD/n/nu+6ndWj1L6/
 EpDoOxWRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEQUVzEyTNDPXvy3w+20zYLr
 HNNjK/n9/D3+z29VbbhsVsLseXSNLcM/je1e/M9nMbQ8/29tx6XxavJRw8Qv8599tjOzkAo8uUO
 bBQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

Since the previous patch, an MP_JOIN is rejected when its SYN is
received if no additional subflows are allowed by the PM: no SYN+ACK is
sent, and this is tracked with the new MPJoinDisallowed MIB counter. The
subtests expecting such joins to be rejected later, with the
MPJoinRejected counter, need to be adapted.

Older kernels, without this new counter, still need to be supported: the
join is then rejected after the SYN+ACK.

The subtests where the limit of subflows is reached are not modified:
the additional joins are still rejected after the SYN+ACK.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9: simplified: when the limit is reached, the joins are no longer
    rejected early, and there is no need to tolerate late rejects.
    (Clashiko)
    Note (Clashiko): the label "syn rejected" is still used when the
    joins are rejected after the SYN+ACK: pre-existing.
    Note (Sashiko): with SYN cookies, a SYN+ACK is now always sent when
    the limit is reached. The lower number is still expected, for the
    older kernels: extra ones are tolerated in this case.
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
 tools/testing/selftests/net/mptcp/mptcp_join.sh | 28 +++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
index 8ba3b00bf1e4..7928f0dd48f4 100755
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
@@ -1612,6 +1614,13 @@ chk_join_nr()
 		fail_test "got $count JOIN[s] syn rx expected $syn_nr"
 	fi
 
+	# without this counter, the joins are rejected after the SYN+ACK
+	if [ "${disallowed}" -gt 0 ] &&
+	   [ -z "$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinDisallowed")" ]; then
+		syn_rej=$((syn_rej + disallowed))
+		syn_ack_nr=$((syn_ack_nr + disallowed))
+	fi
+
 	with_cookie=$(ip netns exec $ns2 sysctl -n net.ipv4.tcp_syncookies)
 	count=$(mptcp_lib_get_counter ${ns2} "MPTcpExtMPJoinSynAckRx")
 	if [ -z "$count" ]; then
@@ -1701,6 +1710,13 @@ chk_join_nr()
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
@@ -2180,8 +2196,8 @@ subflows_tests()
 		pm_nl_set_limits $ns2 0 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# subflow
@@ -4092,8 +4108,8 @@ userspace_tests()
 		pm_nl_set_limits $ns2 1 1
 		pm_nl_add_endpoint $ns2 10.0.3.2 flags subflow
 		run_tests $ns1 $ns2 10.0.1.1
-		join_syn_rej=1 \
-			chk_join_nr 1 1 0
+		join_disallowed=1 \
+			chk_join_nr 1 0 0
 	fi
 
 	# userspace pm type does not send join
@@ -4116,8 +4132,8 @@ userspace_tests()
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

